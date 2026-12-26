# KIFLA OS Micro 0.1 Alpha

An experimental, ultra-light amd64 Debian 13 (Trixie)-based live operating system, built automatically by GitHub Actions.

## Micro profile

This build deliberately avoids a full desktop environment and display manager.

- Debian 13 Trixie minimal live base
- Openbox standalone window manager
- Xorg core + libinput, VMware and VESA display drivers
- xinit starts the graphical session after lightweight TTY auto-login
- tint2 panel, PCManFM file manager and xterm terminal
- NetworkManager CLI: `nmtui` and `nmcli`; wpa_supplicant for Wi-Fi
- Targeted Wi-Fi and AMD graphics firmware only
- No LXQt, KDE, GNOME, LightDM, PipeWire, browser, office suite, media player, graphical settings suite or graphical installer
- No APT recommended packages
- BIOS/UEFI hybrid live ISO

The live session auto-starts Openbox on tty1. Right-click the desktop for the application menu. Use the terminal for network setup with `nmtui` or `nmcli`. Audio services and larger applications can be added later if testing shows they are needed.

This is a live-preview image, not yet an installable release. A separate installer edition can be made later so the minimal image does not carry installer payload.

Memory and ISO-size goals are not benchmarks. We will measure actual idle RAM, image size and hardware compatibility after the first successful build and VM boot.

## Build

The workflow at `.github/workflows/build-kifla-os.yml` builds the image on GitHub-hosted infrastructure whenever files under `kifla-os/` change on `main`.

The artifact is named `KIFLA-OS-Micro-0.1-alpha-amd64` and contains:

`KIFLA-OS-Micro-0.1-alpha-amd64.iso`

## VirtualBox test settings

- Type: Linux
- Version: Debian (64-bit)
- RAM: 1024 MB recommended; try 768 MB as a lower-bound experiment
- CPUs: 1
- Disk: 12 GB dynamically allocated (live preview does not require installation)
- Firmware: BIOS first; test EFI separately
- Network: NAT
- Graphics controller: VMSVGA
- Video memory: 32 MB
- 3D acceleration: off

Boot the ISO and check that the desktop starts, then test the terminal, file manager and network tools. Use a disposable VM. This alpha is experimental and not intended for production systems.

## Licensing

The distribution is based on Debian and includes packages under their respective licenses. Debian trademark and redistribution guidelines apply. Original KIFLA OS build scripts and configuration are under the MIT License. This does not relicense Debian, Linux, Openbox, Xorg, or third-party components.
