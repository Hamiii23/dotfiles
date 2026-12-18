#!/bin/sh
# Current track if music is playing, otherwise a greeting. Never prints nothing.
if [ "$(playerctl status 2>/dev/null)" = "Playing" ]; then
    playerctl metadata --format '󰎈  {{markup_escape(trunc(title, 24))}}  ·  {{markup_escape(trunc(artist, 16))}}' 2>/dev/null
else
    h=$(date +%H)
    h=${h#0}
    if [ "$h" -ge 5 ] && [ "$h" -lt 12 ]; then
        g="󰖨  Good morning"
    elif [ "$h" -ge 12 ] && [ "$h" -lt 17 ]; then
        g="󰖙  Good afternoon"
    elif [ "$h" -ge 17 ] && [ "$h" -lt 22 ]; then
        g="󰖛  Good evening"
    else
        g="󰖔  Up late"
    fi
    echo "$g, ${USER:-friend}"
fi
