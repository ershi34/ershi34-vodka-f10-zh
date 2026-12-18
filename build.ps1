param(
    [Parameter(Mandatory = $true)]
    [string]$SourceDir
)

$ErrorActionPreference = 'Stop'
$source = (Resolve-Path -LiteralPath $SourceDir).Path
$patch = Join-Path $PSScriptRoot 'patches\f10-zh-v0.7.7.patch'
$expectedCommit = '6a4f304a73eb96a7ba3504a956ec93f4d6527614'
$actualCommit = (& git -C $source rev-parse HEAD).Trim()
if ($LASTEXITCODE -ne 0) { throw 'Could not read the source Git commit.' }
if ($actualCommit -ne $expectedCommit) {
    throw "Expected upstream commit $expectedCommit; found $actualCommit."
}
if (& git -C $source status --porcelain) {
    throw 'SourceDir must have a clean working tree before applying the patch.'
}

& git -C $source apply --check $patch
if ($LASTEXITCODE -ne 0) { throw 'The localization patch does not apply cleanly.' }
& git -C $source apply $patch
if ($LASTEXITCODE -ne 0) { throw 'Could not apply the localization patch.' }

$env:RUSTFLAGS = '-C target-cpu=x86-64-v3'
$env:CARGO_PROFILE_RELEASE_LTO = 'fat'
$env:CARGO_PROFILE_RELEASE_CODEGEN_UNITS = '1'

Push-Location $source
try {
    & cargo build --release --locked -p larp --target x86_64-pc-windows-msvc
    if ($LASTEXITCODE -ne 0) { throw 'Cargo build failed.' }
    Write-Output (Join-Path $source 'target\x86_64-pc-windows-msvc\release\vodka.exe')
}
finally {
    Pop-Location
}
