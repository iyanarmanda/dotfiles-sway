#!/usr/bin/env bash

if systemctl --user is-active --quiet mpd.service; then
    systemctl --user stop mpd.socket mpd.service 2>/dev/null
    notify-send \
        -a mpd \
        -h string:x-canonical-private-synchronous:mpd_next \
        "MPD" \
        "Daemon deactivated"
else
    systemctl --user start mpd.service
    notify-send \
        -a mpd \
        -h string:x-canonical-private-synchronous:mpd_next \
        "MPD" \
        "Daemon activated"
fi
