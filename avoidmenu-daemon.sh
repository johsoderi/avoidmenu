#!/usr/bin/env bash

activate_for_app="$1"
cursor_check_delay=$2
limit_y=$3
bounce_speed=$4
app_switch_check_delay=$5
current_app=
old_app=

~/.local/share/avoidmenu/avoidmenu-do "$cursor_check_delay" "$limit_y" "$bounce_speed" &
#/usr/local/bin/python ~/.local/share/avoidmenu/avoidmenu-do.py "$cursor_check_delay" "$limit_y" "$bounce_speed" &

while [ 1 ] ; do
	current_app="$(osascript -e 'get name of (info for (path to frontmost application))')"
	if [[ "$current_app" == "$activate_for_app" ]] ; then
		if [[ "$current_app" != "$old_app" ]] ; then
			old_app="$current_app"
			touch /tmp/avoidmenu_on
		fi
	else
		if [[ "$current_app" != "$old_app" ]] ; then
			old_app="$current_app"
			rm /tmp/avoidmenu_on &>/dev/null
		fi
	fi
	sleep $app_switch_check_delay
done >/dev/null
app_switch_check_delay
