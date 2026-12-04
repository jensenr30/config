#!/bin/bash
source install-helper.sh

$i i3-wm

$i xorg

$i polybar
$i dmenu
$i arandr # GUI tool for monitor config using xrandr
# $i picom # compositor
$i feh
$i nm-connection-editor

# notification server
$i libnotify dunst
# necessary for X pop up calendar
$i yad xdotool
# authorization agent & GUI
$i polkit lxqt-policykit

$i unclutter


$i xorg-xinit
# overwrite ~/.xinitrc with defaults
orig=/etc/X11/xinit/xinitrc
mine="$HOME/.xinitrc"
echo "copying $orig to $mine"
cp "$orig" "$mine"

sed -i "/twm &/,$ d" "$HOME/.xinitrc" && bat ~/.xinitrc
echo 'source "$HOME/.xinitrc-ryan"' >> "$mine"
echo "Diff between $orig and $mine:"
diff --color=auto /etc/X11/xinit/xinitrc ~/.xinitrc
