[CmdletBinding()]
param(
    [string]$Recipe,
    [switch]$Check,
    [switch]$ShowInstructions
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$systemRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$manifestPath = Join-Path $systemRoot 'recipe-manifest.json'
$manifest = Get-Content -Raw -Encoding UTF8 -LiteralPath $manifestPath | ConvertFrom-Json
$supportedSchemaVersion = 4

if ([int]$manifest.schemaVersion -ne $supportedSchemaVersion) {
    throw "Unsupported recipe manifest schemaVersion '$($manifest.schemaVersion)'. Expected $supportedSchemaVersion."
}

$allRecipes = @($manifest.recipes)
$duplicateRecipeIds = @($allRecipes | Group-Object id | Where-Object { $_.Count -gt 1 })
if ($duplicateRecipeIds.Count -gt 0) {
    throw "Duplicate recipe id(s): $($duplicateRecipeIds.Name -join ', ')."
}

$duplicateOutputs = @($allRecipes | Group-Object output | Where-Object { $_.Count -gt 1 })
if ($duplicateOutputs.Count -gt 0) {
    throw "Duplicate recipe output path(s): $($duplicateOutputs.Name -join ', ')."
}

foreach ($bookProperty in $manifest.books.PSObject.Properties) {
    $bookPath = [System.IO.Path]::GetFullPath((Join-Path $systemRoot $bookProperty.Value.dir))
    if (-not (Test-Path -LiteralPath $bookPath -PathType Container)) {
        throw "Canonical book directory '$($bookProperty.Name)' was not found at $bookPath."
    }
    $duplicateBlocks = @(
        Get-ChildItem -LiteralPath $bookPath -File -Filter '*.md' |
            Where-Object { $_.Name -match '^\d{2}-' } |
            Group-Object { $_.Name.Substring(0, 2) } |
            Where-Object { $_.Count -gt 1 }
    )
    if ($duplicateBlocks.Count -gt 0) {
        throw "Canonical book '$($bookProperty.Name)' has more than one file for block(s): $($duplicateBlocks.Name -join ', ')."
    }
}

foreach ($recipeDefinition in $allRecipes) {
    $duplicateSources = @(
        $recipeDefinition.sources |
            ForEach-Object { "$($_.book):$($_.block)" } |
            Group-Object |
            Where-Object { $_.Count -gt 1 }
    )
    if ($duplicateSources.Count -gt 0) {
        throw "Recipe '$($recipeDefinition.id)' has duplicate source dependency/dependencies: $($duplicateSources.Name -join ', ')."
    }

    $duplicateReferences = @(
        $recipeDefinition.approvedReferences |
            Group-Object |
            Where-Object { $_.Count -gt 1 }
    )
    if ($duplicateReferences.Count -gt 0) {
        throw "Recipe '$($recipeDefinition.id)' has duplicate approved reference(s): $($duplicateReferences.Name -join ', ')."
    }
}

function Normalize-Text {
    param([Parameter(Mandatory = $true)][string]$Text)

    return (($Text -replace "`r`n", "`n") -replace "`r", "`n").TrimEnd() + "`n"
}

function Get-SourceBlock {
    param(
        [Parameter(Mandatory = $true)][string]$BookPath,
        [Parameter(Mandatory = $true)][int]$Block
    )

    # One file per block: <BookPath>/<NN>-<slug>.md. Block 0 is the whole preamble,
    # including the unnumbered sections (authority order, pattern status, contents).
    $prefix = '{0:D2}-' -f $Block
    $blockFiles = @(
        Get-ChildItem -LiteralPath $BookPath -File -Filter '*.md' |
            Where-Object { $_.Name.StartsWith($prefix) }
    )
    if ($blockFiles.Count -ne 1) {
        throw "Block $Block was not found (or is ambiguous) in $BookPath."
    }

    $lines = @(Get-Content -Encoding UTF8 -LiteralPath $blockFiles[0].FullName)
    $heading = if ($Block -eq 0) { "$($lines[0]) - preamble" } else { $lines[0] }
    # A large block may keep topic files in <BookPath>/<NN>/ (Master8). They are part of the
    # same block: fingerprint the main file followed by every topic file in name order.
    $topicDir = Join-Path $BookPath ('{0:D2}' -f $Block)
    if (Test-Path -LiteralPath $topicDir -PathType Container) {
        foreach ($topic in Get-ChildItem -LiteralPath $topicDir -File -Filter '*.md' | Sort-Object Name) {
            $lines += "<!-- topic: $($topic.Name) -->"
            $lines += @(Get-Content -Encoding UTF8 -LiteralPath $topic.FullName)
        }
    }
    $text = Normalize-Text ($lines -join "`n")
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $bytes = [System.Text.Encoding]::UTF8.GetBytes($text)
        $hashBytes = $sha.ComputeHash($bytes)
        $hash = ([System.BitConverter]::ToString($hashBytes)).Replace('-', '').ToLowerInvariant()
    }
    finally {
        $sha.Dispose()
    }

    return [pscustomobject]@{
        Heading = $heading
        Hash = $hash
    }
}

if ($ShowInstructions -and (!$Check -or !$Recipe)) {
    throw 'Reading instructions requires -Check and -Recipe <id>.'
}
$recipes = $allRecipes
if ($Recipe) {
    $recipes = @($recipes | Where-Object { $_.id -eq $Recipe })
    if ($recipes.Count -ne 1) {
        throw "Recipe '$Recipe' was not found in $manifestPath."
    }
}

# Validate the entire set before returning the requested instructions.
if ($ShowInstructions) { $recipes = $allRecipes }
$instructions = $null
$blockCache = @{}

# One scope notice for every generated packet.
$packetGuidance = 'Use the cited book sections for rules. Run `-Check` before use (Master8).' +
    "`n" + 'Preserve unrelated work and follow companion section 2 for write limits.'

$failed = $false
foreach ($recipeDefinition in $recipes) {
    $templatePath = Join-Path $systemRoot $recipeDefinition.template
    $outputPath = Join-Path $systemRoot $recipeDefinition.output
    $template = Get-Content -Raw -Encoding UTF8 -LiteralPath $templatePath

    if ($template.Contains([char]0x2026) -or $template.Contains('...')) {
        throw "Recipe template '$templatePath' contains an ellipsis. Use a complete instruction or a named placeholder."
    }

    foreach ($marker in '{{SOURCE_FINGERPRINTS}}', '{{APPROVED_REFERENCES}}', '{{PACKET_GUIDANCE}}') {
        if ([regex]::Matches($template, [regex]::Escape($marker)).Count -ne 1) {
            throw "Expected exactly one $marker in $templatePath."
        }
    }

    $fingerprints = foreach ($source in $recipeDefinition.sources) {
        $bookDefinition = $manifest.books.($source.book)
        if ($null -eq $bookDefinition) {
            throw "Recipe '$($recipeDefinition.id)' references unknown book '$($source.book)'."
        }

        $bookPath = [System.IO.Path]::GetFullPath((Join-Path $systemRoot $bookDefinition.dir))
        $key = "$($source.book).$($source.block)"
        if (!$blockCache.ContainsKey($key)) {
            $blockCache[$key] = Get-SourceBlock -BookPath $bookPath -Block ([int]$source.block)
        }
        $block = $blockCache[$key]
        "- $($source.book).$($source.block): $($block.Heading) | sha256:$($block.Hash)"
    }

    $references = foreach ($reference in $recipeDefinition.approvedReferences) {
        '- `' + $reference + '`'
    }

    $body = $template.Replace(
        '{{SOURCE_FINGERPRINTS}}',
        ($fingerprints -join "`n")
    ).Replace(
        '{{APPROVED_REFERENCES}}',
        ($references -join "`n")
    ).Replace('{{PACKET_GUIDANCE}}', $packetGuidance)

    $header = @"
<!-- GENERATED FILE. DO NOT EDIT DIRECTLY. -->
<!-- Recipe: $($recipeDefinition.id) | Status: $($recipeDefinition.status) -->
<!-- Source: recipe-manifest.json + $($recipeDefinition.template) -->

"@
    $expected = Normalize-Text ($header + $body)

    if ($Check) {
        if (-not (Test-Path -LiteralPath $outputPath)) {
            Write-Error "Missing generated recipe: $outputPath" -ErrorAction Continue
            $failed = $true
            continue
        }

        $actual = Normalize-Text (Get-Content -Raw -Encoding UTF8 -LiteralPath $outputPath)
        if ($actual -cne $expected) {
            Write-Error "Generated recipe is stale: $outputPath" -ErrorAction Continue
            $failed = $true
        }
        elseif ($ShowInstructions) {
            if ($recipeDefinition.id -eq $Recipe) {
                # Only replace the computed fingerprint list. Keep every check and reference.
                $ids = foreach ($source in $recipeDefinition.sources) { "$($source.book).$($source.block)" }
                $instructions = $body.Replace(($fingerprints -join "`n"), ($ids -join ', '))
            }
        }
        else {
            Write-Output "OK $($recipeDefinition.id)"
        }
        continue
    }

    $outputDirectory = Split-Path -Parent $outputPath
    if (-not (Test-Path -LiteralPath $outputDirectory)) {
        New-Item -ItemType Directory -Path $outputDirectory | Out-Null
    }

    $utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($outputPath, $expected, $utf8WithoutBom)
    Write-Output "Generated $($recipeDefinition.id) -> $outputPath"
}

if ($failed) {
    exit 1
}
if ($ShowInstructions) {
    Write-Output (Normalize-Text $instructions)
}
