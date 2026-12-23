#!/bin/bash
# Active keyboard layout for waybar. bspwm-rs does not report it, so bspwmrc sets the XKB option
# grp_led:scroll and the Scroll Lock LED is on while the second layout is active.
# Prints a line on every change. With more than two layouts it can only tell the first from the rest.

IFS=, read -r first second _ <<< "${XKB_DEFAULT_LAYOUT:-us,ru}"
second=${second:-$first}

# a pipe nobody writes to: `read -t` on it waits without starting a `sleep` each time
exec {idle}<> <(:)

last=
while :; do
	now=$first
	for led in /sys/class/leds/*::scrolllock/brightness; do
		{ read -r on < "$led"; } 2>/dev/null && [ "$on" != 0 ] && now=$second && break
	done
	if [ "$now" != "$last" ]; then
		printf '%s\n' "${now^^}" || exit
		last=$now
	fi
	read -rt 0.3 -u "$idle"
done
