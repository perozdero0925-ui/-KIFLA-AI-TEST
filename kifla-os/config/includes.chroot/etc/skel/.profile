# KIFLA OS Micro: start the graphical session automatically on tty1.
if [ -z "${DISPLAY:-}" ] && [ "$(tty 2>/dev/null)" = "/dev/tty1" ]; then
    exec startx
fi
