#!/usr/bin/env bash

# This file is part of The RetroPie Project
#
# The RetroPie Project is the legal property of its developers, whose names are
# too numerous to list here. Please refer to the COPYRIGHT.md file distributed with this source.
#
# See the LICENSE.md file at the top-level directory of this distribution and
# at https://raw.githubusercontent.com/RetroPie/RetroPie-Setup/master/LICENSE.md
#

rp_module_id="lr-zcdi"
rp_module_desc="Philips CDI -Philips CDi emulator library for libretro"
rp_module_help="ROM Extensions: .chd .iso .zip\n\nCopy your roms to $romdir/cdimono1\n\nCopy bios (cdi200.rom, cdi220b.rom, vmpega.rom) to $biosdir/cdimono1/bios\n\n"
rp_module_repo="git https://github.com/pastisme/zcdi.git main"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-zcdi() {
    gitPullOrClone
}

function build_lr-zcdi() {
    cmake .
	make
    md_ret_require="$md_build/zcdi_libretro.so"
}

function install_lr-zcdi() {
    md_ret_files=(
        'zcdi_libretro.so'
    )
}

function configure_lr-zcdi() {
    mkRomDir "cdimono1"
	mkUserDir "${biosdir}/cdimono1"
    defaultRAConfig "cdimono1"

    addEmulator 1 "$md_id" "cdimono1" "$md_inst/zcdi_libretro.so"
    addSystem "cdimono1" "Philips CDI" ".chd .iso .7z .zip"
}
