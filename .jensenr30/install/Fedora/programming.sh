#!/usr/bin/bash

source install-helper.sh

$i  \
    git \
    vim neovim \
    make bear cmake\
    gcc clang mingw64-gcc mingw32-gcc \
    rust cargo \
    uv \
    sdl2-compat sdl2-compat-devel \
    glm-devel \
    glslc glslang spirv-tools libshaderc libshaderc-devel \
    vulkan-headers vulkan-loader-devel vulkan-validation-layers vulkan-validation-layers-devel vulkan-tools \
    gamemode
