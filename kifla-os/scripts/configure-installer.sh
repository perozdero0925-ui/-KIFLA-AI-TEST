#!/bin/bash
set -Eeuo pipefail

variant="${1:?Usage: configure-installer.sh Micro|Lite DESTINATION}"
dest="${2:?Destination include tree is required}"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$(cd -- "${script_dir}/.." && pwd)"

# The small Micro edition deliberately remains installer-free.
if [ "$variant" != "Lite" ]; then
  exit 0
fi

put() {
  local rel="$1" mode="$2"
  mkdir -p "$(dirname -- "${dest}/${rel}")"
  cat > "${dest}/${rel}"
  chmod "$mode" "${dest}/${rel}"
}

branding_dir="${dest}/etc/calamares/branding/debian"
mkdir -p "$branding_dir"
rsvg-convert --width=512 --height=512 "${source_dir}/branding/kifla-installer.svg" > "$branding_dir/kifla-logo.png"
rsvg-convert --width=960 --height=540 "${source_dir}/branding/kifla-nebula.svg" > "$branding_dir/kifla-welcome.png"

install -D -m 0644 "$branding_dir/kifla-logo.png" "${dest}/usr/share/icons/hicolor/512x512/apps/kifla-installer.png"
install -D -m 0644 "$branding_dir/kifla-logo.png" "${dest}/usr/share/pixmaps/kifla-installer.png"

put etc/calamares/branding/debian/branding.desc 0644 <<'EOF'
---
componentName: debian
welcomeStyleCalamares: false
welcomeExpandingLogo: true
windowExpanding: normal
windowSize: 900px,620px
windowPlacement: center

strings:
  productName: "KIFLA OS"
  shortProductName: "KIFLA"
  version: "0.2 Alpha"
  shortVersion: "0.2"
  versionedName: "KIFLA OS 0.2 Alpha"
  shortVersionedName: "KIFLA 0.2"
  bootloaderEntryName: "KIFLA OS"
  productUrl: "https://github.com/perozdero0925-ui/-KIFLA-AI-TEST"
  supportUrl: "https://github.com/perozdero0925-ui/-KIFLA-AI-TEST/issues"
  knownIssuesUrl: "https://github.com/perozdero0925-ui/-KIFLA-AI-TEST/issues"
  releaseNotesUrl: "https://github.com/perozdero0925-ui/-KIFLA-AI-TEST/releases"

images:
  productIcon: "kifla-logo.png"
  productLogo: "kifla-logo.png"
  productWelcome: "kifla-welcome.png"

style:
  SidebarBackground: "#0b1626"
  SidebarText: "#dceaf7"
  SidebarTextCurrent: "#07111e"
  SidebarBackgroundCurrent: "#5bd9e8"
EOF

# Rebrand Debian's live-media launcher without changing its tested installer wrapper.
put usr/share/applications/calamares-install-debian.desktop 0644 <<'EOF'
[Desktop Entry]
Type=Application
Version=1.0
Name=Install KIFLA OS
GenericName=KIFLA OS Installer
Exec=calamares-install-debian
Comment=Install KIFLA OS on this computer
Keywords=kifla;system;install;installer
Icon=kifla-installer
Terminal=false
Categories=Qt;System;
StartupWMClass=calamares
StartupNotify=true
EOF

put etc/kifla-release 0644 <<'EOF'
KIFLA OS 0.2 Alpha
Debian GNU/Linux 13 (Trixie) base
EOF

put etc/skel/.config/mimeapps.list 0644 <<'EOF'
[Default Applications]
text/html=firefox-esr.desktop
x-scheme-handler/http=firefox-esr.desktop
x-scheme-handler/https=firefox-esr.desktop
x-scheme-handler/about=firefox-esr.desktop
application/pdf=org.gnome.Evince.desktop
video/mp4=vlc.desktop
video/x-matroska=vlc.desktop
audio/mpeg=vlc.desktop
EOF

put "etc/skel/Desktop/Install KIFLA OS.desktop" 0755 <<'EOF'
[Desktop Entry]
Type=Application
Name=Install KIFLA OS
Comment=Install KIFLA OS to your computer
Exec=calamares-install-debian
Icon=kifla-installer
Terminal=false
Categories=System;
EOF

put "etc/skel/Desktop/Web Browser.desktop" 0755 <<'EOF'
[Desktop Entry]
Type=Application
Name=Web Browser
Comment=Browse the web with Firefox ESR
Exec=firefox-esr %u
Icon=firefox-esr
Terminal=false
Categories=Network;WebBrowser;
EOF

put "etc/skel/Desktop/File Manager.desktop" 0755 <<'EOF'
[Desktop Entry]
Type=Application
Name=File Manager
Comment=Browse files and removable drives
Exec=pcmanfm-qt
Icon=system-file-manager
Terminal=false
Categories=System;FileTools;FileManager;
EOF

put "etc/skel/Desktop/LibreOffice Writer.desktop" 0755 <<'EOF'
[Desktop Entry]
Type=Application
Name=LibreOffice Writer
Comment=Create and edit documents
Exec=libreoffice --writer %U
Icon=libreoffice-writer
Terminal=false
Categories=Office;WordProcessor;
EOF

echo "KIFLA Lite installer and everyday desktop defaults configured under $dest"
