#!/bin/bash
set -Eeuo pipefail

variant="${1:?Usage: configure-desktop.sh Micro|Lite DESTINATION}"
dest="${2:?Destination include tree is required}"
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source_dir="$(cd -- "${script_dir}/.." && pwd)"
wallpaper_dir="${dest}/usr/share/backgrounds/kifla-os"
wallpaper="${wallpaper_dir}/kifla-nebula.png"

case "$variant" in
  Micro|Lite) ;;
  *) echo "Unknown KIFLA edition: $variant" >&2; exit 2 ;;
esac

put() {
  local rel="$1" mode="$2"
  mkdir -p "$(dirname -- "${dest}/${rel}")"
  cat > "${dest}/${rel}"
  chmod "$mode" "${dest}/${rel}"
}

# Give the low-memory Micro edition compressed swap without reserving RAM up front.
if [ "$variant" = "Micro" ]; then
  put etc/default/zramswap 0644 <<'EOF'
PERCENT=50
PRIORITY=100
EOF
  mkdir -p "${dest}/etc/systemd/system/multi-user.target.wants"
  ln -sfn /usr/lib/systemd/system/zramswap.service \
    "${dest}/etc/systemd/system/multi-user.target.wants/zramswap.service"
fi

install -D -m 0644 "${source_dir}/branding/kifla-nebula.svg" "${wallpaper_dir}/kifla-nebula.svg"
rsvg-convert --width=1920 --height=1080 "${wallpaper_dir}/kifla-nebula.svg" > "$wallpaper"
test -s "$wallpaper"

put usr/share/themes/KIFLA/openbox-3/themerc 0644 <<'EOF'
# KIFLA Openbox theme — deep navy with a restrained cyan accent.
border.width: 2
padding.width: 8
padding.height: 5
window.client.padding.width: 0
window.client.padding.height: 0
window.active.title.bg: Solid Flat
window.active.title.bg.color: #10243b
window.active.border.color: #35c9dd
window.active.label.bg: Parentrelative
window.active.label.text.color: #eefaff
window.active.label.text.justify: Center
window.active.title.separator.color: #2a8099
window.inactive.title.bg: Solid Flat
window.inactive.title.bg.color: #0c1728
window.inactive.border.color: #263d56
window.inactive.label.bg: Parentrelative
window.inactive.label.text.color: #a9bfd2
window.inactive.label.text.justify: Center
window.inactive.title.separator.color: #20374f
window.*.button.*.bg: Parentrelative
window.active.button.*.image.color: #d7f5fb
window.inactive.button.*.image.color: #9ab0c4
window.active.button.hover.image.color: #5de3ed
window.inactive.button.hover.image.color: #5de3ed
menu.border.width: 1
menu.border.color: #244760
menu.overlap.x: -1
menu.overlap.y: 0
menu.separator.color: #29465f
menu.separator.padding.height: 5
menu.title.bg: Solid Flat
menu.title.bg.color: #10243b
menu.title.text.color: #59d9e9
menu.title.text.justify: Left
menu.items.bg: Solid Flat
menu.items.bg.color: #0b1626
menu.items.text.color: #e2edf7
menu.items.disabled.text.color: #71859a
menu.items.active.bg: Solid Flat
menu.items.active.bg.color: #16465d
menu.items.active.text.color: #75e6ef
menu.items.padding.x: 10
menu.items.padding.y: 6
osd.border.width: 1
osd.border.color: #35c9dd
osd.bg: Solid Flat
osd.bg.color: #0b1626
osd.label.text.color: #eefaff
EOF

put etc/skel/.config/openbox/rc.xml 0644 <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<openbox_config xmlns="http://openbox.org/3.4/rc">
  <theme>
    <name>KIFLA</name>
    <titleLayout>NLIMC</titleLayout>
    <keepBorder>yes</keepBorder>
    <animateIconify>yes</animateIconify>
    <font place="ActiveWindow"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="InactiveWindow"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
    <font place="MenuHeader"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="MenuItem"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
    <font place="ActiveOnScreenDisplay"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="InactiveOnScreenDisplay"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
  </theme>
  <desktops>
    <number>4</number>
    <firstdesk>1</firstdesk>
    <names><name>Workspace 1</name><name>Workspace 2</name><name>Workspace 3</name><name>Workspace 4</name></names>
    <popupTime>700</popupTime>
  </desktops>
  <keyboard>
    <keybind key="W-t"><action name="Execute"><command>xterm</command></action></keybind>
    <keybind key="W-e"><action name="Execute"><command>pcmanfm --profile=kifla</command></action></keybind>
    <keybind key="W-space"><action name="ShowMenu"><menu>root-menu</menu></action></keybind>
    <keybind key="W-d"><action name="ToggleShowDesktop"/></keybind>
    <keybind key="W-F1"><action name="Desktop"><to>1</to></action></keybind>
    <keybind key="W-F2"><action name="Desktop"><to>2</to></action></keybind>
    <keybind key="W-F3"><action name="Desktop"><to>3</to></action></keybind>
    <keybind key="W-F4"><action name="Desktop"><to>4</to></action></keybind>
  </keyboard>
</openbox_config>
EOF

put etc/skel/.config/openbox/menu.xml 0644 <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<openbox_menu xmlns="http://openbox.org/3.4/menu">
  <menu id="root-menu" label="KIFLA OS">
    <separator label="KIFLA OS  •  MICRO"/>
    <item label="Files"><action name="Execute"><command>pcmanfm --profile=kifla</command></action></item>
    <item label="Terminal"><action name="Execute"><command>xterm</command></action></item>
    <separator/>
    <item label="Reload window manager"><action name="Reconfigure"/></item>
    <item label="Restart desktop"><action name="Restart"/></item>
    <item label="Log out"><action name="Exit"/></item>
  </menu>
</openbox_menu>
EOF

put etc/skel/.config/openbox/autostart 0644 <<'EOF'
#!/bin/sh
# KIFLA Micro desktop services.
tint2 -c "$HOME/.config/tint2/kifla.tint2rc" &
pcmanfm --desktop --profile=kifla &
EOF

put etc/skel/.config/gtk-3.0/settings.ini 0644 <<'EOF'
[Settings]
gtk-theme-name=Adwaita
gtk-icon-theme-name=Adwaita
gtk-font-name=Sans 10
gtk-application-prefer-dark-theme=1
gtk-cursor-theme-name=Adwaita
EOF

if [ "$variant" = "Micro" ]; then
  put etc/skel/.config/tint2/kifla.tint2rc 0644 <<'EOF'
# KIFLA OS Micro — slim bottom panel
rounded = 9
border_width = 1
background_color = #0b1626 96
border_color = #244760 100
panel_items = L T S C
panel_size = 100% 36
panel_margin = 0 0
panel_padding = 10 4 8
panel_background_id = 1
panel_position = bottom center horizontal
panel_layer = top
panel_dock = 0
panel_shrink = 0
autohide = 0
strut_policy = follow_size
wm_menu = 1
disable_transparency = 1
launcher_padding = 7 3 7
launcher_background_id = 0
launcher_icon_size = 20
launcher_item_app = /usr/share/applications/kifla-files.desktop
launcher_item_app = /usr/share/applications/kifla-terminal.desktop
taskbar_mode = single_desktop
taskbar_padding = 4 2 4
taskbar_background_id = 0
taskbar_active_background_id = 2
taskbar_name = 1
taskbar_name_font = Sans 9
taskbar_name_font_color = #b8cadd 100
taskbar_active_font_color = #65deeb 100
taskbar_icon_size = 18
taskbar_show_icon = 1
taskbar_show_name = 1
taskbar_align = left
systray_padding = 6 3 6
systray_background_id = 0
systray_icon_size = 18
clock_padding = 8 0
clock_background_id = 0
clock_font = Sans 9
clock_font_color = #e8f4ff 100
clock_format = %H:%M
clock_format_alt = %A, %d %B %Y
clock_tooltip = %A, %d %B %Y
tooltip_padding = 6 4
tooltip_background_id = 2
tooltip_font = Sans 9
tooltip_font_color = #e8f4ff 100
EOF

  put etc/skel/.config/pcmanfm/kifla/desktop-items-0.conf 0644 <<'EOF'
[*]
wallpaper_mode=crop
wallpaper_common=1
wallpaper=/usr/share/backgrounds/kifla-os/kifla-nebula.png
desktop_bg=#08111f
desktop_fg=#e8f4ff
desktop_shadow=#050a12
desktop_font=Sans 10
show_wm_menu=1
sort=name;ascending;
show_documents=0
show_trash=1
show_mounts=1
EOF

  put etc/skel/.config/pcmanfm/kifla/pcmanfm.conf 0644 <<'EOF'
[config]
bm_open_method=0
[volume]
mount_on_startup=1
mount_removable=1
autorun=0
[ui]
always_show_tabs=0
max_tab_chars=32
win_width=900
win_height=620
maximized=0
media_in_new_tab=0
desktop_folder_new_win=0
change_tab_on_drop=1
close_on_unmount=1
focus_previous=0
side_pane_mode=places
view_mode=icon
show_hidden=0
sort=name;ascending;
toolbar=newtab;navigation;home;
show_statusbar=1
pathbar_mode_buttons=0
EOF

  put usr/share/applications/kifla-files.desktop 0644 <<'EOF'
[Desktop Entry]
Type=Application
Name=KIFLA Files
Comment=Browse files and folders
Exec=pcmanfm --profile=kifla
Icon=system-file-manager
Categories=System;FileTools;FileManager;
Terminal=false
EOF

  put usr/share/applications/kifla-terminal.desktop 0644 <<'EOF'
[Desktop Entry]
Type=Application
Name=KIFLA Terminal
Comment=Open a terminal window
Exec=xterm
Icon=utilities-terminal
Categories=System;TerminalEmulator;
Terminal=false
EOF

else
  put etc/skel/.config/openbox/rc.xml 0644 <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<openbox_config xmlns="http://openbox.org/3.4/rc">
  <theme>
    <name>KIFLA</name>
    <titleLayout>NLIMC</titleLayout>
    <keepBorder>yes</keepBorder>
    <animateIconify>yes</animateIconify>
    <font place="ActiveWindow"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="InactiveWindow"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
    <font place="MenuHeader"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="MenuItem"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
    <font place="ActiveOnScreenDisplay"><name>Sans</name><size>10</size><weight>Bold</weight><slant>Normal</slant></font>
    <font place="InactiveOnScreenDisplay"><name>Sans</name><size>10</size><weight>Normal</weight><slant>Normal</slant></font>
  </theme>
  <desktops><number>4</number><firstdesk>1</firstdesk><names><name>Workspace 1</name><name>Workspace 2</name><name>Workspace 3</name><name>Workspace 4</name></names><popupTime>700</popupTime></desktops>
  <keyboard>
    <keybind key="W-t"><action name="Execute"><command>qterminal</command></action></keybind>
    <keybind key="W-e"><action name="Execute"><command>pcmanfm-qt</command></action></keybind>
    <keybind key="W-F12"><action name="ShowMenu"><menu>root-menu</menu></action></keybind>
    <keybind key="W-d"><action name="ToggleShowDesktop"/></keybind>
  </keyboard>
</openbox_config>
EOF

  put etc/skel/.config/openbox/menu.xml 0644 <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<openbox_menu xmlns="http://openbox.org/3.4/menu">
  <menu id="root-menu" label="KIFLA OS">
    <separator label="KIFLA OS  •  LITE"/>
    <item label="File Manager"><action name="Execute"><command>pcmanfm-qt</command></action></item>
    <item label="Terminal"><action name="Execute"><command>qterminal</command></action></item>
    <item label="Text Editor"><action name="Execute"><command>featherpad</command></action></item>
    <separator/>
    <item label="Desktop settings"><action name="Execute"><command>lxqt-config</command></action></item>
    <item label="Restart desktop"><action name="Restart"/></item>
    <item label="Log out"><action name="Exit"/></item>
  </menu>
</openbox_menu>
EOF

  put etc/skel/.config/lxqt/lxqt.conf 0644 <<'EOF'
[General]
theme=KIFLA
icon_theme=Adwaita
single_click_activate=false
tool_button_style=ToolButtonTextBesideIcon
palette_override=true

[Qt]
font="Sans,10,-1,5,50,0,0,0,0,0"
doubleClickInterval=400
style=Fusion
wheelScrollLines=3

[Palette]
base_color=#101a2a
highlight_color=#17647d
highlighted_text_color=#f2fbff
link_color=#59d9e9
link_visited_color=#9b92ef
text_color=#e6f0fb
tooltip_base_color=#12243a
tooltip_text_color=#e6f0fb
window_color=#0b1423
window_text_color=#e6f0fb
EOF

  put usr/share/lxqt/themes/KIFLA/lxqt-panel.qss 0644 <<'EOF'
/* KIFLA OS LXQt panel */
QWidget { color: #e7f1fc; font-family: "Sans"; font-size: 10pt; }
QToolButton, QPushButton { color: #e7f1fc; background: transparent; border: 1px solid transparent; border-radius: 7px; padding: 4px 8px; }
QToolButton:hover, QPushButton:hover { background-color: #18334c; border-color: #28536e; }
QToolButton:pressed, QPushButton:pressed { background-color: #174b62; color: #6de3ed; }
QMenu { color: #e7f1fc; background-color: #0d192a; border: 1px solid #2a4b67; padding: 5px; }
QMenu::item { padding: 6px 24px; border-radius: 4px; }
QMenu::item:selected { color: #70e4ed; background-color: #16445d; }
QMenu::separator { height: 1px; background: #29455d; margin: 5px 8px; }
QToolTip { color: #effaff; background-color: #10243b; border: 1px solid #35c9dd; padding: 4px 7px; }
EOF

  put usr/share/lxqt/themes/KIFLA/lxqt-runner.qss 0644 <<'EOF'
QWidget { color: #e7f1fc; background-color: #0d192a; }
QLineEdit { color: #f0f8ff; background-color: #101f33; border: 1px solid #2f627b; border-radius: 7px; padding: 8px; }
QListView, QTreeView { color: #e7f1fc; background-color: #0d192a; border: 0; }
QListView::item:selected, QTreeView::item:selected { color: #70e4ed; background-color: #16445d; }
EOF

  put usr/share/lxqt/themes/KIFLA/lxqt-notificationd.qss 0644 <<'EOF'
QWidget { color: #e7f1fc; background-color: #0d192a; border: 1px solid #2a4b67; border-radius: 8px; }
QLabel { color: #e7f1fc; background: transparent; }
EOF

  put etc/lightdm/lightdm-gtk-greeter.conf 0644 <<'EOF'
[greeter]
background=/usr/share/backgrounds/kifla-os/kifla-nebula.png
user-background=false
theme-name=Adwaita
icon-theme-name=Adwaita
font-name=Sans 10
xft-antialias=true
xft-hintstyle=hintslight
xft-rgba=rgb
indicators=~host;~spacer;~clock;~session;~power
EOF

  put usr/lib/kifla/set-wallpaper 0755 <<'EOF'
#!/bin/sh
# Apply KIFLA wallpaper after the LXQt desktop module is available.
set -eu
wallpaper="/usr/share/backgrounds/kifla-os/kifla-nebula.png"
attempt=0
[ -r "$wallpaper" ] || exit 0
while [ "$attempt" -lt 20 ]; do
    if pgrep -u "${USER:-user}" -x pcmanfm-qt >/dev/null 2>&1; then
        pcmanfm-qt --profile=lxqt --set-wallpaper="$wallpaper" --wallpaper-mode=zoom
        exit 0
    fi
    sleep 1
    attempt=$((attempt + 1))
done
exit 0
EOF

  put etc/skel/.config/autostart/kifla-wallpaper.desktop 0644 <<'EOF'
[Desktop Entry]
Type=Application
Name=KIFLA Desktop Branding
Comment=Apply the KIFLA OS desktop wallpaper
Exec=/usr/lib/kifla/set-wallpaper
OnlyShowIn=LXQt;
NoDisplay=true
Terminal=false
StartupNotify=false
EOF
fi

echo "KIFLA $variant desktop assets configured under $dest"
