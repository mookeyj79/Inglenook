#!/usr/bin/env bash
# bottom's part of the CLI/TUI scene, run from its recipe's stage steps. btm watches a
# small fixed machine (machine.py) instead of the container: proot lays its /proc and
# /sys over the real ones, and taskset holds btm to four real CPUs so the machine's
# four decide the count. Every number is the same on every update, so once the graphs
# have filled their 30 second window the screen holds still.
# PROOT_NO_SECCOMP: with its seccomp shortcut, proot 5.4 on Ubuntu 26.04 sees no file
# opened after the start, so the app would read the real /proc.
# The settings here are layout and update rate only, never a color. The process list
# has focus, with its top row selected.
set -euo pipefail
here=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
mkdir -p ~/.config/bottom
cat >> ~/.config/bottom/bottom.toml <<'CONF'

[flags]
rate = "500ms"
default_time_value = "30s"
disable_gpu = true
no_write = true

[[row]]
  ratio = 2
  [[row.child]]
    type = "cpu"
[[row]]
  ratio = 2
  [[row.child]]
    type = "mem"
  [[row.child]]
    type = "net"
[[row]]
  ratio = 3
  [[row.child]]
    ratio = 1
    type = "temp"
  [[row.child]]
    ratio = 3
    type = "proc"
    default = true
CONF

machine="$HOME/btm-machine"
mkdir -p "$machine"
cat > ~/.inglenook-cli <<SH
python3 -I '$here/machine.py' '$machine' "\$(id -u)" &
until [ -e '$machine/ready' ]; do sleep 0.05; done
PROOT_NO_SECCOMP=1 exec proot -b '$machine/proc:/proc' -b '$machine/sys:/sys' -b '$machine/passwd:/etc/passwd' taskset -c 0-3 btm 2>/dev/null
SH
