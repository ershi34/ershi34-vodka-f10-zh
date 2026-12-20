param(
    [Parameter(Mandatory = $true)]
    [string]$SourceDir,
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$source = (Resolve-Path -LiteralPath $SourceDir).Path
$patch  = Join-Path $PSScriptRoot 'patches\f10-zh-v0.8.1.patch'
$expectedCommit = 'da4549a766325faecbd58d7c0b830b1614d2b44b'

if (-not (Test-Path -LiteralPath $patch)) {
    throw "Patch file not found: $patch"
}

$actualCommit = (& git -C $source rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0) { throw 'Could not read the source Git commit.' }
if ($actualCommit -ne $expectedCommit) {
    throw "Expected upstream v0.8.1 commit $expectedCommit; found $actualCommit."
}
if (& git -C $source status --porcelain) {
    throw 'SourceDir must have a clean working tree before applying the patch.'
}

& git -C $source apply --check $patch
if ($LASTEXITCODE -ne 0) { throw 'The F10 localization patch does not apply cleanly.' }
& git -C $source apply $patch
if ($LASTEXITCODE -ne 0) { throw 'Could not apply the F10 localization patch.' }

if ($SkipBuild) {
    Write-Output "Patch applied cleanly to $source."
    exit 0
}

$env:RUSTFLAGS = '-C target-cpu=x86-64-v3'
$env:CARGO_PROFILE_RELEASE_LTO = 'fat'
$env:CARGO_PROFILE_RELEASE_CODEGEN_UNITS = '1'

Push-Location $source
try {
    & cargo build --release --locked -p larp --target x86_64-pc-windows-msvc
    if ($LASTEXITCODE -ne 0) { throw 'Cargo build failed.' }
    $outExe = Join-Path $source 'target\x86_64-pc-windows-msvc\release\vodka.exe'
    Write-Output "Build succeeded: $outExe"
    Write-Output ("SHA-256: " + (Get-FileHash -LiteralPath $outExe -Algorithm SHA256).Hash.ToLower())
}
finally {
    Pop-Location
}
