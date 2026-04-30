$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

$SrcDir = Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath "../src")
$ToolchainDir = Resolve-Path -Path (Join-Path -Path $PSScriptRoot -ChildPath "../src/toolchain")
$KernelOutputDir = Join-Path -Path $SrcDir -ChildPath "output"

# Toolchain Paths
$ClangBin = Join-Path -Path $ToolchainDir -ChildPath "clang/host/linux-x86/clang-r383902/bin"

# Add to PATH
$Env:PATH = "$ClangBin`:$Env:PATH"

# Environment Variables
$Env:ARCH = "arm64"
$Env:CROSS_COMPILE = "aarch64-linux-gnu-"
$Env:LLVM = "1"
$Env:LLVM_IAS = "1"
$Env:KCFLAGS = "-w"
$Env:CONFIG_SECTION_MISMATCH_WARN_ONLY = "y"

Set-Location -Path $SrcDir

# Write-Host -Object "Generating config..."
# make O=$KernelOutputDir a03s_defconfig

# Write-Host -Object "Preparing kernel for module build..."
# make O=$KernelOutputDir --jobs=$([System.Environment]::ProcessorCount) modules_prepare

# Write-Host -Object "Building modules..."
# make O=$KernelOutputDir --jobs=$([System.Environment]::ProcessorCount) modules

make O=$KernelOutputDir --jobs=$([System.Environment]::ProcessorCount)
