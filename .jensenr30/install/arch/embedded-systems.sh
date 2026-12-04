#!/bin/bash

source install-helper.sh

#===============================================================================
# embedded systems
#===============================================================================
# this is for dronecan_gui_tool:
$i python-pip python-setuptools python-wheel python-numpy python-pyqt5
$i --asdeps qt5-svg
$p dronecan
$p git+https://github.com/DroneCAN/gui_tool@master
# arm GNU build chain
#
$i arm-none-eabi-gcc arm-none-eabi-gdb
$i --asdeps arm-none-eabi-newlib
$i multilib-devel   # 32-bit libraries for compiling for ARM etc.

# electronics
$i pulseview
$y gtkterm

