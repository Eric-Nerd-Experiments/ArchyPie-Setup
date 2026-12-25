#!/usr/bin/env bash

# This file is part of RetroPie-Extra, a supplement to RetroPie.
# For more information, please visit:
#
# https://github.com/RetroPie/RetroPie-Setup
# https://github.com/Exarkuniv/RetroPie-Extra
#
# See the LICENSE file distributed with this source and at
# https://raw.githubusercontent.com/Exarkuniv/RetroPie-Extra/master/LICENSE
#

rp_module_id="lr-jollycv"
rp_module_desc="Jolly Good ColecoVision, CreatiVision, and My Vision Emulator port for libretro."
rp_module_help="ROM Extensions: .col .cv .bin .rom .zip .7z\n\nCopy your roms to $romdir/coleco $romdir/crvision $romdir/myvision\n\nCopy the required BIOS files colecovision.rom md5 2c66f5911e5b42b8ebe113403548eee7 to $biosdir"
rp_module_licence="https://github.com/libretro/jollycv/blob/master/LICENSES"
rp_module_repo="git https://github.com/libretro/jollycv.git"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-jollycv() {
    gitPullOrClone
}

function build_lr-jollycv() {
    cd "libretro"
    make clean
    make
    md_ret_require="${md_build}/libretro/jollycv_libretro.so"
}

function install_lr-jollycv() {
    md_ret_files=(
        '/libretro/jollycv_libretro.so'
    )
}

function configure_lr-jollycv() {
    local system
    for system in coleco colecoh coleco-proto coleco-sgm coleco-hb crvision myvision; do
        mkRomDir "$system"
        defaultRAConfig "$system"
        addEmulator 0 "${md_id}" "$system" "${md_inst}/jollycv_libretro.so"
        addSystem "$system"
    done
}
