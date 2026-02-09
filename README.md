# wireguard-a03s

Magisk module that adds WireGuard VPN support to Samsung Galaxy A03s stock kernel.

## Features

- **WireGuard Support**: Compiles `wireguard.ko` and required crypto modules
- **Magisk Module**: Packages kernel modules into a flashable zip
- **Automated Build**: GitHub Actions workflow handles toolchain setup and compilation

## Installation

1. Go to the [Releases](../../releases) page
2. Download the latest `wireguard-a03s.zip`
3. Flash via Magisk

## Building

Builds are run via GitHub Actions. To trigger a build:

1. Fork this repository
2. Go to **Actions** → **Build**
3. Click **Run workflow**

The workflow will:

- Download the Android Clang toolchain
- Enable WireGuard in the kernel config
- Build the kernel modules
- Package and upload a Magisk module zip to GitHub Releases

### Local Build

> [!NOTE]
> Local builds require Linux with `aria2`, `tar`, and `make` installed.

```powershell
./scripts/Install-Tools.ps1
./scripts/Enable-WireGuard.ps1
./scripts/Build-Kernel.ps1
./scripts/New-Release.ps1
```
