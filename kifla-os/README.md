# KIFLA OS 0.3 Alpha

Experimental Debian GNU/Linux 13 (Trixie) desktop for 64-bit PCs.

## KIFLA Lite
LXQt, LightDM, KIFLA dark theme and nebula wallpaper; Firefox ESR, Thunderbird, LibreOffice, VLC, Evince, desktop utilities, and a KIFLA-branded Calamares installer.

The desktop hub provides launchers for:
- **KIFLA Cloud:** opens the configured KIFLA workspace in Firefox. Default: https://kifla-test.pages.dev. Change the URL in Settings.
- **KIFLA Browser:** launches Firefox ESR.
- **KIFLA Terminal:** launches QTerminal and the normal Linux shell.
- **KIFLA AI Terminal:** calls an OpenAI-compatible /chat/completions endpoint. Configure base URL and model in Settings. The API key is requested per session and not saved. Responses appear in the terminal-style UI; suggested commands are never auto-executed.

**Account integration status:** Cloud authentication is currently handled by the configured website. Native shared KIFLA-account SSO and first-party AI model routing are not yet connected; those require the KIFLA backend's documented authentication and API contract. Do not enter your KIFLA password as an API key.

## KIFLA Micro
Minimal Openbox/tint2 live desktop for older computers, with zram. No full KIFLA app suite or installer.

## Live login
Username: `user`; password: `live`. Change it after installation. Alpha images are for testing.

## Build outputs
- `KIFLA-OS-Micro-0.3-alpha-amd64.iso`
- `KIFLA-OS-Lite-0.3-alpha-amd64.iso`

Automated package/file checks do not replace booting the ISO and testing installation in a disposable VM. Back up data before installation.

## VirtualBox
Micro: 1 CPU, 768 MB–1 GB RAM, 12 GB disk, VMSVGA.
Lite: 2 CPUs, 4 GB RAM, 32 GB disk, VMSVGA.

Original KIFLA OS files are MIT-licensed. Debian and third-party applications retain their upstream licenses.
