# KIFLA OS 0.1 Alpha

An experimental, lightweight amd64 Debian 13 (Trixie)-based live operating system, built automatically by GitHub Actions.

## Lightweight design

- Debian 13 Trixie (minimal base)
- LXQt core desktop with Openbox window manager
- LightDM login manager
- X11 for broad, low-overhead compatibility in this first prototype
- NetworkManager with the small Qt nm-tray applet
- PipeWire audio
- FeatherPad text editor and LXQt power management
- Targeted Wi-Fi and graphics firmware only
- No KDE Plasma, GNOME, office suite, preinstalled browser, media suite, or development toolchain
- Debian live installer integration
- BIOS/UEFI hybrid ISO target
- APT recommends disabled to reduce installed packages

The intent is a small, responsive base that can run on older computers. Web browsers and larger applications can be installed later by the user. Memory and disk targets are design goals, not verified benchmarks until the ISO is built and tested.

## Build

The workflow at `.github/workflows/build-kifla-os.yml` builds the image on GitHub-hosted infrastructure whenever files under `kifla-os/` change on `main`.

The resulting artifact is named `KIFLA-OS-0.1-alpha-amd64` and contains:

`KIFLA-OS-0.1-alpha-amd64.iso`

## VirtualBox test settings

For a lightweight compatibility test on a host with limited memory:

- Type: Linux
- Version: Debian (64-bit)
- RAM: 1536 MB (use 2048 MB if the installer or live session needs it)
- CPUs: 1
- Disk: 20 GB dynamically allocated
- Firmware: BIOS first; test EFI separately
- Network: NAT
- Video memory: 64 MB
- 3D acceleration: off initially

Boot the ISO and try the live desktop first. Test networking, display, audio and shutdown before attempting installation. Use a disposable VM disk; this alpha is not intended for production systems.

## Licensing

The distribution is based on Debian and includes packages under their respective licenses. Debian trademark and redistribution guidelines apply. This repository's original build scripts and configuration are provided under the MIT License. This does not relicense Debian, Linux, LXQt, Openbox, or third-party components.
