# KIFLA OS 0.1 Alpha

An experimental, amd64 Debian 13 (Trixie)-based live operating system, built automatically by GitHub Actions.

## Current prototype

- Debian 13 Trixie
- KDE Plasma desktop
- SDDM display manager
- Wayland-capable desktop session
- NetworkManager networking
- PipeWire audio
- Firefox ESR, Dolphin, Konsole, Kate, Ark, Gwenview and VLC
- Debian live installer integration
- BIOS/UEFI hybrid ISO target

This is an early technical prototype. KIFLA-specific branding, custom applications, AI integration, updates, accessibility review and hardware testing are intentionally deferred.

## Build

The workflow at `.github/workflows/build-kifla-os.yml` builds the image on GitHub-hosted infrastructure whenever files under `kifla-os/` change on `main`.

The resulting artifact is named `KIFLA-OS-0.1-alpha-amd64` and contains:

`KIFLA-OS-0.1-alpha-amd64.iso`

## VirtualBox test settings

- Type: Linux
- Version: Debian (64-bit)
- RAM: 4096 MB minimum (6144 MB recommended)
- CPUs: 2
- Disk: 40 GB dynamically allocated
- Firmware: start with BIOS; try EFI if needed
- Network: NAT
- Video memory: 128 MB; enable 3D acceleration only if the VM behaves correctly

Boot the ISO and choose the live system first. Test networking, display, audio and shutdown before attempting installation. Use a disposable VM disk; this alpha is not intended for production systems.

## Licensing

The distribution is based on Debian and includes packages under their respective licenses. Debian trademark and redistribution guidelines apply. This repository's build scripts and configuration are provided under the MIT License unless a file states otherwise.
