# Z5-20261220-01 · Local HR and payroll checks

Run on 20 December 2026, Windows, backend 0c6df91f, Angular 57108fec. Use PowerShell 7 from the directory containing both repositories. Assign $e to this evidence directory. No hosted settings, secrets or database required. The original backend run used an existing Debug build. The probe uses a temporary build and a test-only preparation unit of work, followed by explicit persistence for the compact settings case. EF InMemory does not verify SQL locking, rollback, HTTP binding, filters or authorisation on an HTTP request.

```powershell
$t = (Resolve-Path 'SigmaBackend/tests/SiGma.BranchAccess.Tests').Path
$project = Join-Path $t 'SiGma.BranchAccess.Tests.csproj'
$out = Join-Path $env:TEMP ('sigma-z5-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $out | Out-Null
$filter = (Get-Content "$e/filter.txt" -Raw).Trim()
dotnet test $project --no-build --no-restore --filter $filter --results-directory $out --logger 'trx;LogFileName=hr.trx'
Push-Location SiGmaAngularFrontEnd
$includes = Get-Content "$e/specs.txt" | ForEach-Object { "--include=$_" }
node --max-old-space-size=6144 ./node_modules/@angular/cli/bin/ng.js test --watch=false --browsers=ChromeHeadless --progress=false @includes
Pop-Location
dotnet build $project --no-restore --no-dependencies -p:CustomAfterMicrosoftCommonTargets="$e/probe.targets" -o "$out/bin"
$src = Join-Path $t 'bin/Debug/net10.0'
Get-ChildItem $src -File -Filter 'SiGma.*.dll' | Where-Object Name -ne 'SiGma.BranchAccess.Tests.dll' | Copy-Item -Destination "$out/bin"
Copy-Item "$src/SiGma.BranchAccess.Tests.deps.json" "$out/bin"
dotnet vstest "$out/bin/SiGma.BranchAccess.Tests.dll" --TestCaseFilter:FullyQualifiedName~PhaseFiveSettingsProbe --ResultsDirectory:$out "--Logger:trx;LogFileName=settings2.trx"
```

- Backend ran 230 cases in 6 min 12 s, with 220 passed, 10 failed and none skipped. All 10 stopped at SiGmaDbContext.SaveChangesAsync line 490 with TransactionIgnoredWarning. See [results](backend.csv) and [selection](filter.txt).
- Angular built 41 selected spec files. Chrome Headless 159 on Windows ran 162 cases with 120 successes and 42 failures. See [first errors and locations](ui.csv) and [selection](specs.txt).
- The isolated probe build had 30 warnings and no errors. The first launch lacked SiGma.Helpers and did not exercise the four cases. Copying the Debug dependencies and dependency manifest as above allowed all four to execute. Three rejection cases passed and the preservation assertion failed. See [results](settings.csv), [probe](PhaseFiveSettingsProbe.cs) and [build import](probe.targets).
- [Screen inventory](screens.csv) is a selection of the phase 5 rows from the system screen review tracker. The settings column lists dependencies to verify. No acceptance count is inferred.
