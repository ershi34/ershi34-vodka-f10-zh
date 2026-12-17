param([Parameter(Mandatory=$true)][string]$SourceDir)
$ErrorActionPreference='Stop'
$patch=Join-Path $PSScriptRoot 'patches\f10-zh.patch'
git -C $SourceDir apply --check $patch
git -C $SourceDir apply $patch
$env:RUSTFLAGS='-C target-cpu=x86-64-v3'
$env:CARGO_TARGET_DIR=Join-Path $PSScriptRoot 'target'
cargo build --release --locked -p larp --target x86_64-pc-windows-msvc

