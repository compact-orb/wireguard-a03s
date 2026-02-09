$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

$ToolchainDir = Join-Path $PSScriptRoot "../src/toolchain"
New-Item -ItemType Directory -Path $ToolchainDir | Out-Null

# Android Clang r383902
$ClangUrl = "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/tags/android-11.0.0_r3/clang-r383902.tar.gz"
$ClangDir = Join-Path $ToolchainDir "clang/host/linux-x86/clang-r383902"

aria2c --max-connection-per-server=16 --split=16 --out="clang-r383902.tar.gz" $ClangUrl

New-Item -Path $ClangDir -ItemType Directory -Force | Out-Null

tar --extract --file="clang-r383902.tar.gz" --directory=$ClangDir

Remove-Item -Path "clang-r383902.tar.gz"

Write-Host -Object "Toolchain setup complete."
