#!/bin/sh
# Calendar text for the lockscreen widget
A='#b4a0ff' # accent
export LC_ALL=C.UTF-8

# Clock: white hours, dim colon, accent minutes ("cards.sh clock")
if [ "$1" = clock ]; then
    printf "%s<span alpha='45%%'>:</span><span foreground='%s'>%s</span>" "$(date +%H)" "$A" "$(date +%M)"
    exit 0
fi

# Greeting + track pieces for the side card ("cards.sh gicon|gtext|name|ttitle|tartist")
case "$1" in
gicon | gtext)
    h=$(date +%H)
    h=${h#0}
    [ -z "$h" ] && h=0
    if [ "$h" -ge 5 ] && [ "$h" -lt 12 ]; then
        i="󰖨"
        t="Good morning,"
    elif [ "$h" -ge 12 ] && [ "$h" -lt 17 ]; then
        i="󰖙"
        t="Good afternoon,"
    elif [ "$h" -ge 17 ] && [ "$h" -lt 22 ]; then
        i="󰖛"
        t="Good evening,"
    else
        i="󰖔"
        t="Up late,"
    fi
    [ "$1" = gicon ] && echo "$i" || echo "$t"
    exit 0
    ;;
name)
    echo "${USER:-friend}"
    exit 0
    ;;
ttitle | tartist)
    if [ "$(playerctl status 2>/dev/null)" = "Playing" ]; then
        if [ "$1" = ttitle ]; then
            playerctl metadata --format '󰎈  {{markup_escape(trunc(title, 22))}}' 2>/dev/null
        else
            playerctl metadata --format '{{markup_escape(trunc(artist, 26))}}' 2>/dev/null
        fi
    else
        [ "$1" = ttitle ] && echo "<span alpha='45%'>󰝚  Nothing playing</span>" || echo " "
    fi
    exit 0
    ;;
esac

today=$(date +%-d)
first=$(date +%Y-%m-01)
col=$(($(date -d "$first" +%u) - 1))
last=$(date -d "$first +1 month -1 day" +%d)
last=${last#0}

printf "<span foreground='%s'><b>%s</b></span> <span alpha='45%%'>%s</span>\n\n" \
    "$A" "$(date +%B)" "$(date +%Y)"
printf "<span alpha='45%%'>Mo Tu We Th Fr</span> <span alpha='28%%'>Sa Su</span>\n"
printf '%*s' $((col * 3)) ''

d=1
while [ $d -le $last ]; do
    wd=$((col % 7))
    if [ $d -eq "$today" ]; then
        printf "<span foreground='%s'><b>%2d</b></span> " "$A" $d
    elif [ $wd -ge 5 ]; then
        printf "<span alpha='50%%'>%2d</span> " $d
    else
        printf '%2d ' $d
    fi
    col=$((col + 1))
    d=$((d + 1))
    [ $((col % 7)) -eq 0 ] && [ $d -le $last ] && printf '\n'
done
