#!/bin/sh

make_timestamp()
{
    timestamp=""
    timestamp=$(date +%Y-%m-%dT%H:%M:%S)
    echo "$timestamp"
}
WORKING_DIR="$HOME/.timelog"
FILENAME="$WORKING_DIR/logged-time.csv"
if [ ! -d "$WORKING_DIR" ]; then
    mkdir "$HOME"/.timelog
fi
if [ ! -f "$FILENAME" ]; then
    touch "$FILENAME"
fi
LAST_LINE="$(tail -1 "$FILENAME")"
if [ -z "$LAST_LINE" ]; then
    notify-send "Time Log" "Started Logging Time !"
    echo "Started At, Finished At, Duration, Description" > "$FILENAME"
    echo "$(make_timestamp)" >> "$FILENAME"
    exit 0
fi
WORD_COUNT="$(echo "$LAST_LINE" | wc -w)"
if [ "$WORD_COUNT" -eq "1" ]; then
    TIMESTAMP_START="$(date -d"$LAST_LINE" +%s)"
    TIMESTAMP_END="$(date +%s)"
    COUNT="$((TIMESTAMP_END - TIMESTAMP_START))"
    MINUTES="$((COUNT / 60 % 60))"
    HOURS="$((COUNT / 60 / 60))"
    TIMESTAMP_END_ISO8601="$(date -d@"$TIMESTAMP_END" +%Y-%m-%dT%H:%M:%S)"
    DESCRIPTION=$(whiptail --title "Work Time Logger" --inputbox "Input description" 10 60 3>&1 1>&2 2>&3)
    echo "$(cat "$FILENAME"), ""$TIMESTAMP_END_ISO8601"", ""$HOURS":"$MINUTES"", ""$DESCRIPTION""" > "$FILENAME"
    exit 0
else
    notify-send "Time Log" "Started Logging Time !"
    echo "$(make_timestamp)" >> "$FILENAME"
fi
