#!/bin/bash

# basic GUI programs I want on every linux desktop environment
source install-helper.sh


$i alacritty
$i tk # for gitk to work

$i firefox

# fonts
$i ttf-inconsolata-nerd
$i noto-fonts-cjk #chinese, japan, korean
$y ttf-joypixels # emoji

#$i dolphin
# all dolphin deps
#$i ffmpegthumbs kde-cli-tools kdegraphics-thumbnailers kio-admin konsole purpose
# fix dolphin's broken 'open with' menu - see .profile too
#$i archlinux-xdg-menu
#kbuildsycoca6

$i thunar
$i thunar-archive-plugin tumbler xfce4-settings 
$y --asdeps ffmpegthumbnailer ffmpeg-audio-thumbnailer tumbler-folder-thumbnailer libopenraw libgsf libgepub

$i keepassxc xdotool xsel
$i ark p7zip unrar
$i gparted

# media
$i vlc mplayer vlc-plugins-all
$y sumatrapdf

# media creation
#$i kolourpaint

$i pavucontrol

# information about hardware
$y hardinfo2

# emoji selector
$y emote
