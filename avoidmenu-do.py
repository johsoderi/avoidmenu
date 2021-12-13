#!/usr/bin/env python2.7

import autopy.mouse as mouse
from time import sleep
from sys import argv
from os import path
try:
    update_delay = float(argv[1])
    limit_y = float(argv[2])
    bounce_speed = float(argv[3])
except:
    print("Missing arg(s), using defaults")
    print("Writing /tmp/avoidmenu_on")
    with open("/tmp/avoidmenu_on", "w") as f:
        f.write("stand-alone mode")
    update_delay = 0.003
    limit_y = 7
    bounce_speed = 1.0

while True:
	if (path.isfile("/tmp/avoidmenu_on")):
		x, y = mouse.location()
		if y < limit_y:
			mouse.move(x, (y+bounce_speed))
	sleep(update_delay)
