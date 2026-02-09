$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

$SrcDir = Join-Path -Path $PSScriptRoot -ChildPath "../src"
$DefconfigPath = Join-Path -Path $SrcDir -ChildPath "arch/arm64/configs/a03s_defconfig"

Write-Host -Object "Modifying $DefconfigPath to enable WireGuard..."

$ConfigLines = Get-Content -Path $DefconfigPath

# Remove existing WireGuard configs to avoid duplicates
$ConfigLines = $ConfigLines | Where-Object -FilterScript { $_ -notmatch "^(CONFIG_WIREGUARD|CONFIG_CRYPTO_LIB_CHACHA20POLY1305|CONFIG_CRYPTO_LIB_CURVE25519|CONFIG_CRYPTO_LIB_BLAKE2S|CONFIG_CRYPTO_LIB_POLY1305|CONFIG_CRYPTO_CHACHA20_NEON|CONFIG_CRYPTO_POLY1305_NEON)" }

# Append WireGuard config
$ConfigLines += "CONFIG_WIREGUARD=m"
$ConfigLines += "CONFIG_CRYPTO_LIB_CHACHA20POLY1305=m"
$ConfigLines += "CONFIG_CRYPTO_LIB_CURVE25519=m"
$ConfigLines += "CONFIG_CRYPTO_LIB_BLAKE2S=m"
$ConfigLines += "CONFIG_CRYPTO_LIB_POLY1305=m"
$ConfigLines += "CONFIG_CRYPTO_CHACHA20_NEON=m"
$ConfigLines += "CONFIG_CRYPTO_POLY1305_NEON=m"

$ConfigLines | Set-Content -Path $DefconfigPath

Write-Host -Object "WireGuard enabled in defconfig."
