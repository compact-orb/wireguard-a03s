$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

$ModuleName = "wireguard-a03s"
$DistDir = Join-Path -Path $PSScriptRoot -ChildPath "../dist"
$OutputDir = Join-Path -Path $PSScriptRoot -ChildPath "../output"

# Copy Template
$TemplateDir = Join-Path -Path $PSScriptRoot -ChildPath "../template"
New-Item -Path $DistDir -ItemType Directory | Out-Null
Copy-Item -Path "$TemplateDir/*" -Destination $DistDir -Recurse

# Inject commit SHA into module.prop
$CommitSha = git rev-parse --short=7 HEAD
$ModuleProp = Join-Path -Path $DistDir -ChildPath "module.prop"
$Content = Get-Content -Path $ModuleProp -Raw
$Content = $Content -replace "version=.*", "version=build-$CommitSha"
$Content = $Content -replace "versionCode=.*", "versionCode=$(Get-Date -Format 'yyyyMMdd')"
Set-Content -Path $ModuleProp -Value $Content -NoNewline

# Copy Module
$ModulesDir = Join-Path -Path $DistDir -ChildPath "modules"
New-Item -Path $ModulesDir -ItemType Directory | Out-Null

$KernelModules = @(
    "drivers/net/wireguard/wireguard.ko",
    "lib/crypto/libchacha20poly1305.ko",
    "lib/crypto/libcurve25519.ko",
    "lib/crypto/libcurve25519-generic.ko",
    "lib/crypto/libblake2s.ko",
    "lib/crypto/libblake2s-generic.ko",
    "arch/arm64/crypto/chacha-neon.ko",
    "arch/arm64/crypto/poly1305-neon.ko"
)

foreach ($Module in $KernelModules) {
    $ModulePath = Join-Path -Path $PSScriptRoot -ChildPath "../src/output/$Module"
    Copy-Item -Path $ModulePath -Destination $ModulesDir
}

# Strip modules
$ToolchainDir = Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath "../src/toolchain")
$LLVMStrip = Join-Path -Path $ToolchainDir -ChildPath "clang/host/linux-x86/clang-r383902/bin/llvm-strip"

Get-ChildItem -Path $ModulesDir -Filter "*.ko" | ForEach-Object -Process {
    Write-Host -Object "Stripping $($_.Name)..."
    & $LLVMStrip --strip-debug $_.FullName
}

# Zip it
New-Item -Path $OutputDir -ItemType Directory | Out-Null
$ZipFile = Join-Path -Path $OutputDir -ChildPath "$ModuleName.zip"
Set-Location -Path $DistDir
zip -r9 $ZipFile .

Write-Host -Object "Package created at $ZipFile"
