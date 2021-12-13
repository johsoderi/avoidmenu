# avoidmenu

Avoid accidentally unhiding the macOS menu bar when using an app in fullscreen

## Description
### Problem:
![problem](https://me.qr.ax/random/problem.gif)
### "Solution":
![solution](https://me.qr.ax/random/solution.gif)

The auto-hiding menu bar in macOS fullscreen mode can be a pain in the rear end when you're using an app with its own menues/tabs at the top of the screen.
Searching for a solution to this problem, the only one I found that did anything for me was to use the Python module `autopy`, specifically the `autopy.mouse` part.

The way it prevents the menu bar from unhiding is to literally move the cursor down whenever it comes close to the trigger area.
This method is of course janky as whole h***, and not an ideal solution in any shape or form. That said, it's fairly effective.

You might need to fiddle with the values to get it running smooth without putting unnecessary strain on your CPU.

**Regarding the 7.6 MiB binary:** I couldn't get autopy.mouse to work in python 3 on my M1 machine, but YMMV.
`avoidmenu-do` is a portable binary made with pyinstaller, for those who don't want to muck around with Python 2.7 modules.
The binary is used by default, but you can use `avoidmenu-do.py` if you prefer, by (un)commenting the relevant lines in `avoidmenu-daemon.sh`.

Tested in Monterey on M1 Max MBP and Big Sur on Intel i7 MBP.

## Installation
```
mkdir -p ~/.local/share    # -p creates any dirs that aren't already there
cd ~/.local/share
git clone https://gitlab.com/johsoderi/avoidmenu.git
mkdir -p ~/.local/bin
ln -s ~/.local/share/avoidmenu/avoidmenu-run ~/.local/bin/avoidmenu
```
If `~/.local/bin/` is not in path, add this line to your `~/.bash_profile` or `~/.zshrc` :
```
export PATH=$PATH:~/.local/bin
```
## Usage
```
$ avoidmenu [ options ] [ start <app name> | stop | status ]

Options:
-h	show usage
-d	cursor check delay - lower is smoother, but harder on CPU (default: 0.003)
-b	bounce speed - higher means faster bounce-back to Y limit (default: 1.0)
-s	app switch check delay - higher means lower check rate (default: 0)
-l	Y limit - pixel count from top of screen, sets no-go zone (default: 7)

Examples:
$ avoidmenu -d 0.001 -b 2.1 -s 0 -l 60 start 'Google Chrome.app'
$ avoidmenu start iTerm.app
$ avoidmenu stop
$ avoidmenu status
```

## Authors and acknowledgments
By johsoderi, dec 2021. Based on Jarda Dvořák's answer to [this apple.stackexchange question.](https://apple.stackexchange.com/questions/70985/make-the-menu-bar-never-show-while-in-full-screen)
