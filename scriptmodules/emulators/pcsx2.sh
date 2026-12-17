#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="pcsx2"
rp_module_desc="PCSX2: Sony PlayStation 2 Emulator"
rp_module_help="ROM Extensions: .bin .bz2 .chd .cso .dump .gz .ima .img .iso .mdf .z .z2\n\nCopy PS2 ROMs To: ${romdir}/ps2\n\nCopy BIOS Files: ps2-0230a-20080220, ps2-0230e-20080220 & ps2-0230j-20080220 To: ${biosdir}/ps2"
rp_module_licence="GPL3 https://raw.githubusercontent.com/PCSX2/pcsx2/master/COPYING.GPLv3"
rp_module_repo="git https://github.com/PCSX2/pcsx2 master"
rp_module_section="main"
rp_module_flags="!all x86_64 !kms"

function depends_pcsx2() {
    local depends=(
        'clang'
        'cmake'
        'curl'
        'doxygen'
        'extra-cmake-modules'
        'ffmpeg'
        'fmt'
        'glslang'
        'libaio'
        'libglvnd'
        'libpcap'
        'libpng'
        'libwebp'
        'libx11'
        'libxext'
        'libzip'
        'lld'
        'llvm'
        'lz4'
        'ninja'
        'p7zip'
        'png++'
        'portaudio'
        'python'
        'qt6-base'
        'qt6-svg'
        'qt6-tools'
        'qt6-wayland'
        'rapidyaml'
        'sdl2'
        'sndio'
        'soundtouch'
        'spirv-headers'
        'spirv-tools'
        'vulkan-icd-loader'
        'wayland-protocols'
        'wayland'
        'xz'
        'zlib'
        'zstd'
    )
    getDepends "${depends[@]}"
}

function install_bin_pcsx2() {
 aura -A --noconfirm pcsx2
}

function configure_pcsx2() {
    mkRomDir "ps2"
	mkRomDir "ps2-japan"

        addEmulator 0 "$md_id" "ps2" "pcsx2-qt -nofullscreen %ROM%"
        addEmulator 1 "$md_id-nogui" "ps2" "pcsx2-qt -fullscreen -nogui %ROM%"
		 addEmulator 0 "$md_id" "ps2-japan" "pcsx2-qt -nofullscreen %ROM%"
        addEmulator 1 "$md_id-nogui" "ps2-japan" "pcsx2-qt -fullscreen -nogui %ROM%"
 
    addSystem "ps2"
	addSystem "ps2-japan"
}
