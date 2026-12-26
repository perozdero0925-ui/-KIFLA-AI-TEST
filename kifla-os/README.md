# KIFLA OS 0.1 Alpha

KIFLA OS is an experimental, open-source family of lightweight Debian 13 (Trixie) live images for 64-bit PCs.

## Two editions, one base

### KIFLA OS Micro

A minimal graphical live preview intended for older or resource-constrained computers.

- Debian 13 minimal live base
- Openbox standalone window manager
- Xorg core, libinput, VMware and VESA drivers
- Debian Live creates its `user` account at boot and starts Openbox on tty1
- tint2 panel, PCManFM file manager and xterm terminal
- NetworkManager CLI (nmtui / nmcli) and WPA supplicant
- Targeted Wi-Fi and AMD graphics firmware
- No display manager, desktop environment, audio stack, browser, office suite, media player, graphical settings suite or graphical installer

### KIFLA OS Lite

A compact desktop with a normal login screen.

- Debian 13 minimal live base
- LXQt Core desktop with Openbox
- LightDM login manager and greeter
- Xorg display stack
- NetworkManager tray applet
- PipeWire audio
- PCManFM-Qt, QTerminal, FeatherPad and LXQt utilities
- Targeted Wi-Fi and AMD graphics firmware
- No browser, office suite, media player or KDE/GNOME stack

## Live login

Debian Live creates its default account during boot. The live session uses:

- Username: `user`
- Password: `live` (for `sudo` or any prompt that requests a password)

Both editions are configured for the Debian Live automatic session. Micro starts its Openbox session from tty1; Lite uses LightDM to start the LXQt desktop. The `user-setup` package is explicitly included in both editions because this build disables APT recommends, while `live-config` needs `user-setup` to create the account.

Both editions use APT recommends disabled and are live-preview images. They do not include an installer yet.

## Build and downloads

GitHub Actions builds both editions in parallel whenever files under kifla-os/ or the workflow change on main.

Artifacts:
- KIFLA-OS-Micro-0.1-alpha-amd64 — KIFLA-OS-Micro-0.1-alpha-amd64.iso
- KIFLA-OS-Lite-0.1-alpha-amd64 — KIFLA-OS-Lite-0.1-alpha-amd64.iso

Each artifact also contains a SHA-256 checksum file. GitHub Actions artifacts are temporary and retained for 14 days; prereleases contain direct ISO assets.

## VirtualBox test settings

### Micro
- Debian (64-bit), 1 CPU
- 768 MB to 1 GB RAM
- 12 GB dynamically allocated disk
- VMSVGA, 32 MB video memory, 3D acceleration off
- NAT networking

### Lite
- Debian (64-bit), 1 CPU
- 1.5 GB to 2 GB RAM
- 16 GB dynamically allocated disk
- VMSVGA, 64 MB video memory, 3D acceleration off
- NAT networking

Boot each ISO as a live system first. Test display, network, file manager, terminal, audio (Lite only) and shutdown. Memory and ISO-size goals are not benchmarks; measure them after successful boot. Use disposable virtual disks. These alpha images are experimental and not intended for production systems.

## Licensing

Original KIFLA OS project files in this repository are provided under the MIT License. This does not relicense Debian, Linux, LXQt, Openbox, Xorg, or third-party components; each remains under its respective upstream license.
