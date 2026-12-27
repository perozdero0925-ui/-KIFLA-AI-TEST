# KIFLA OS 0.2 Alpha

KIFLA OS is an experimental desktop operating system built on Debian GNU/Linux 13 (Trixie) for 64-bit PCs. The project keeps a lightweight edition for older machines and adds a full everyday desktop edition.

## Editions

### KIFLA OS Micro

A minimal graphical live preview for older or resource-constrained computers.

- Debian 13 minimal live base
- Openbox window manager with the KIFLA dark window theme
- Original KIFLA nebula wallpaper and desktop colors
- Custom tint2 panel, right-click menu and PCManFM desktop
- Terminal and file-manager keyboard shortcuts
- Xorg core, libinput, VMware and VESA drivers
- NetworkManager command-line tools and Wi-Fi support
- zram compressed-memory swap (up to 50% of RAM) to help when memory is tight
- No browser, office suite, audio stack, graphical installer or full desktop settings suite

### KIFLA OS Lite

The standard KIFLA desktop for everyday use, built around LXQt.

- LXQt desktop, LightDM login screen and KIFLA dark theme
- Original KIFLA wallpaper, installer branding, desktop shortcuts and application defaults
- Firefox ESR web browser
- Thunderbird email client
- LibreOffice Writer, Calc and Impress
- VLC media player and Evince PDF viewer
- PCManFM-Qt file manager, GVFS trash and removable-drive support
- QTerminal, FeatherPad, LXQt Archiver, LXImage-Qt and ScreenGrab
- PipeWire audio, WirePlumber and graphical volume controls
- NetworkManager tray applet and Blueman Bluetooth manager
- CUPS printing, graphical printer setup and Simple Scan
- Synaptic graphical package manager and GParted partition editor
- Calamares graphical installer, branded for KIFLA OS
- Common fonts, language infrastructure and useful command-line tools

The Lite installer is started from the desktop shortcut **Install KIFLA OS**. It can partition and format drives. Test it in a virtual machine with a disposable virtual disk before considering installation on physical hardware, and back up anything important first.

## Live login

Debian Live creates a temporary account during boot:

- Username: `user`
- Password: `live` (for `sudo` and prompts that request the live account password)

Change the password after installation. These alpha images are for testing, not production use.

## Build and downloads

GitHub Actions builds Micro and Lite in parallel when files under `kifla-os/` or the workflow change on `main`.

The build checks required packages, KIFLA desktop assets, installer branding and key configuration files inside each generated SquashFS. These automated checks do not replace booting the ISO and completing an installation test on real hardware or in a virtual machine.

Each release includes the ISO and a SHA-256 checksum file:

- `KIFLA-OS-Micro-0.2-alpha-amd64.iso`
- `KIFLA-OS-Lite-0.2-alpha-amd64.iso`

## VirtualBox test settings

### Micro
- Debian (64-bit), 1 CPU
- 768 MB to 1 GB RAM
- 12 GB dynamically allocated disk
- VMSVGA, 32 MB video memory, 3D acceleration off
- NAT networking

### Lite
- Debian (64-bit), 2 CPUs
- 4 GB RAM recommended
- 32 GB dynamically allocated disk
- VMSVGA, 64 MB video memory, 3D acceleration off
- NAT networking

Boot the ISO as a live system first. Test display, network, sound, file manager, browser, office applications, USB/removable media and shutdown. For the installer test, create a separate disposable virtual disk and verify that the installed system boots before using the ISO on a real computer.

These are experimental alpha images. No physical-hardware compatibility or installation success is claimed until tested.

## Licensing

Original KIFLA OS project files in this repository are provided under the MIT License. This does not relicense Debian, Calamares, Firefox, LXQt, Openbox, Xorg, LibreOffice, or other third-party components; each remains under its respective upstream license.
