# working-time-logger
This shell script logs your working time

# Usage

When you will execute this script you will get a notification that logging was started.
Upon a second execution of this script a prompt will appear, where you need to input a short description of your activity.

The timelogs are stored here:
"$HOME/.timelog"

File format is csv.

It works even if your pc was turned off, because the start time was stored in the timelog.

# Dependencies

It depends on:

* notify-send
* whiptail
