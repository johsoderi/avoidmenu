#!/usr/bin/env bash

activate_for_app="$1"
limit_check_delay=$2
limit_y=$3
bounce_delay=$4
app_switch_check_delay=$5
current_app=
old_app=

while [ 1 ] ; do
	current_app="$(osascript -e 'get name of (info for (path to frontmost application))')"
	if [[ "$current_app" == "$activate_for_app" ]] ; then
		if [[ "$current_app" != "$old_app" ]] ; then
			old_app="$current_app"
			#/usr/local/bin/python ~/.local/share/avoidmenu/avoidmenu-do.py "$limit_check_delay" "$limit_y" "$bounce_delay" &
			~/.local/share/avoidmenu/avoidmenu-do "$limit_check_delay" "$limit_y" "$bounce_delay" &
		fi
	else
		if [[ "$current_app" != "$old_app" ]] ; then
			old_app="$current_app"
			pids="$(ps -ef | grep [a]voidmenu-do | awk '{print $2}' | xargs)"
			#pids="$(ps -e | grep [a]voidmenu-do | cut -d' ' -f1 | xargs)"

			for pid in $pids; do
				{ kill $pid && wait $pid; } &>/dev/null
			done
		fi
	fi
	sleep $app_switch_check_delay
done >/dev/null
app_switch_check_delay