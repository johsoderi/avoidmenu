import autopy.mouse as mouse
from time import sleep
from sys import argv

update_delay = float(argv[1]) # default: 0.003
limit_y = float(argv[2]) # default: 7
bounce_delay = float(argv[3]) # default: 1.0


while True:
    x, y = mouse.location()
    if y < limit_y:
        mouse.move(x, (y+bounce_delay))
    sleep(update_delay)