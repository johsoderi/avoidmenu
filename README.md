# avoidmenu

Avoid accidentally unhiding the macOS menu bar when using an app in fullscreen

## Description
<details><summary>Show gif: The problem</summary>
![problem](https://me.qr.ax/random/problem.gif)
</details>

<details><summary>Show gif: The "solution"</summary>
![solution](https://me.qr.ax/random/solution.gif)
</details>

The auto-hiding menu bar in macOS fullscreen mode can be a pain in the rear end when you're using an app with its own menues/tabs/anything at the top of the screen.
Searching for a solution to this problem, the only one I found that did anything for me was to use the Python module `autopy`, specifically the `autopy.mouse` part.

The way it prevents the menu bar from unhiding is to literally move the cursor back down whenever it comes close to the trigger area.
This method is of course janky af, and not an ideal solution in any shape or form.

That said, it's fairly effective so I made an attempt at daemonizing it.

Tested with bash 5 in Monterey on M1 Max MBP and Big Sur on Intel i7 MBP.

Regarding the use of Python 2.7: I couldn't get autopy.mouse to work in Python 3 on my M1 machine, YMMV.

## Installation
```
pip install autopy
mkdir -p ~/.local/share    # -p creates any dirs that aren't already there
cd ~/.local/share
git clone https://gitlab.com/johsoderi/avoidmenu.git
mkdir -p ~/.local/bin
ln -s ~/.local/share/avoidmenu/avoidmenu-ctrl ~/.local/bin/avoidmenu
```
If `~/.local/bin/` is not in path, add this line to your `~/.bash_profile` or `~/.zshrc` :
```
export PATH=$PATH:~/.local/bin
```
## Build avoidmenu-worker from source

# Do the steps described above.

# Don't have rust installed? https://doc.rust-lang.org/cargo/getting-started/installation.html
# tl;dr, run this:
curl https://sh.rustup.rs -sSf | sh

# Build for Intel or M1?
rustup target add x86_64-apple-darwin
# and/or
rustup target add aarch64-apple-darwin

# Clone autopilot-rs
cd ~/.local/share/avoidmenu/src
git clone https://github.com/autopilot-rs/autopilot-rs.git
cd autopilot-rs

# In the current version of autopilot-rs (as of 2021-12-18), the absence of the Insert key on Mac keyboards hinders autopilot from compiling, but simply removing it from the list seems to do the trick:
cat src/key.rs | grep -v 'Insert,' > src/key.rs

cd ../avoidmenu-worker

# Compile avoidmenu-worker for your arch:
cargo build --target=aarch64-apple-darwin # Intel Mac
# and/or
cargo build --target=x86_64-apple-darwin # Apple Silicon

mv ./target/aarch64-apple-darwin/debug/avoidmenu-worker ../
## Usage
<img src="./screenshots/status1.png"  style="height:30%; width:30%" >

```
usage: avoidmenu [OPTIONS] start|restart [APPNAME]
  or   avoidmenu add|remove APPNAME
  or   avoidmenu status|stop

options:
  -c float	cursor check delay - lower is smoother, but harder on CPU (default: 0.003)
  -a float	app switch check delay - higher means lower check rate (default: 0.1)
  -b float	bounce speed - higher means faster bounce-back to y limit (default: 1.0)
  -y int	y limit - pixel count from top of screen, sets no-go zone (default: 7)
  -p string	path to python 2.7 executable (default: /usr/local/bin/python)
  -q		quiet mode - suppress non-error messages

commands:
  start			start the daemon, optionally add an app to trigger app list
  stop			stop the daemon
  restart		restart the daemon
  status		print daemon status & trigger app list
  add APPNAME		add an app to trigger app list
  remove APPNAME|all	remove an app from trigger app list, or empty list with 'all'

examples:
  avoidmenu -c 0.001 -b 0.1 -a 0.2 -y 30 -p '/path/to/python' start 'Google Chrome.app'
  avoidmenu start
  avoidmenu stop
  avoidmenu restart
  avoidmenu status
  avoidmenu add iTerm.app
  avoidmenu remove 'Finder.app'
```

## Authors and acknowledgments
By johsoderi, dec 2021. Based on Jarda Dvořák's answer to [this apple.stackexchange question.](https://apple.stackexchange.com/questions/70985/make-the-menu-bar-never-show-while-in-full-screen)
