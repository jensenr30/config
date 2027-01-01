#!/bin/bash
# install programs for my primary workstation

source install-helper.sh

# package managers
$i flatpak

# internet
$i firefox chromium qbittorrent

$i smbclient

#===============================================================================
# office
#===============================================================================
$i xournalpp libreoffice skanlite
$i --asdeps hunspell hunspell-en_us # libre office (spell check)

#===============================================================================
# media editing
#===============================================================================
$i gimp inkscape shotcut audacity
# fix gimp so it shows up in launcher search
sudo sed -i "s/Name=GNU Image Manipulation Program/Name=GIMP - GNU Image Manipulation Program/g" \
    /usr/share/applications/gimp.desktop

$y gcolor2
$i xf86-input-wacom

# allow obs to make virtual webcam
$i obs-studio linux-headers v4l2loopback-dkms v4l2loopback-utils
sudo modprobe v4l2loopback

#$y simplescreenrecorder

#===============================================================================
# programming
#===============================================================================
$i kdiff3
$y visual-studio-code-bin
$y gnome-keyring # for vs code
$i valgrind

# # installing shit for mcuxpresso IDE
# $y python38
# $y ncurses5-compat-libs

#$p pre-commit
#$i python-pdm
#$i doxygen

# C
$i gcc gdb clang make cmake ninja bear vcpkg
$i check cppcheck lcov
$i cloc # count lines of code
$i uv

# python LSP
$i pyright

$i ruby rubygems # for building unity tests

# graphics
$i opengl-man-pages
$y vulkan-man-pages
$i vulkan-devel
$i radeontop # gpu usage monitor
# graphics / game / networking
$i sdl2 sdl2_gfx sdl2_image sdl2_mixer sdl2_net sdl2_ttf
$y sdl2-manpage-git
$i lib32-mesa # amd 32-bit libraries
$i glm

# cross compiling
$i mingw-w64-gcc

#$y nng
# $i emscripten



#===============================================================================
# containers / virtualization
#===============================================================================
$i docker
$i --asdeps docker-buildx
sudo usermod -aG docker jensen
sudo systemctl enable --now docker

$i virtualbox
$i virt-manager

#===============================================================================
# misc
#===============================================================================
$y qdirstat wine
#$y fsearch piper shutter deepin-screenshot geekbench


# usbtop
$y usbtop
RED='\x1b[31;1m'
NOCOLOR='\033[0m'
sudo modprobe usbmon || echo -e "${RED}error modprobe usbmon!${NOCOLOR}"

#$y via-bin (keyboard customization)
