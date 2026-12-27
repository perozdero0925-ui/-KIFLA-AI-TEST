#!/bin/bash
set -Eeuo pipefail
dest="$1"
src="$(cd -- "$(dirname -- "$0")" && pwd)"
install -D -m 0755 "$src/kifla-center.py" "$dest/usr/lib/kifla/kifla-center.py"
mkdir -p "$dest/usr/share/applications" "$dest/etc/skel/Desktop"
make_desktop(){ local file="$1" name="$2" exec="$3" icon="$4"; cat > "$dest/usr/share/applications/$file.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=$name
Exec=$exec
Icon=$icon
Terminal=false
Categories=Network;System;
EOF
}
make_desktop kifla-center "KIFLA OS" "/usr/bin/python3 /usr/lib/kifla/kifla-center.py" applications-internet
make_desktop kifla-cloud "KIFLA Cloud" "/usr/bin/python3 /usr/lib/kifla/kifla-center.py cloud" folder-cloud
make_desktop kifla-browser "KIFLA Browser" "firefox-esr" web-browser
make_desktop kifla-terminal "KIFLA Terminal" "qterminal" utilities-terminal
make_desktop kifla-ai-terminal "KIFLA AI Terminal" "/usr/bin/python3 /usr/lib/kifla/kifla-center.py ai" utilities-terminal
cp "$dest/usr/share/applications/kifla-center.desktop" "$dest/etc/skel/Desktop/KIFLA OS.desktop"
cp "$dest/usr/share/applications/kifla-cloud.desktop" "$dest/etc/skel/Desktop/KIFLA Cloud.desktop"
cp "$dest/usr/share/applications/kifla-ai-terminal.desktop" "$dest/etc/skel/Desktop/KIFLA AI Terminal.desktop"
chmod 0755 "$dest/etc/skel/Desktop/"*.desktop
