#!/usr/bin/env bash

# This file is part of The RetroPie Project
#
# The RetroPie Project is the legal property of its developers, whose names are
# too numerous to list here. Please refer to the COPYRIGHT.md file distributed with this source.
#
# See the LICENSE.md file at the top-level directory of this distribution and
# at https://raw.githubusercontent.com/RetroPie/RetroPie-Setup/master/LICENSE.md
#

rp_module_id="lr-uw8"
rp_module_desc="A libretro port of the microw8 fantasy console based on wasm3"
rp_module_help="ROM Extensions: .wasm .uw8 .zip .7z"
rp_module_repo="git https://github.com/libretro/uw8-libretro.git main"
rp_module_section="exp"

function sources_lr-uw8() {
    gitPullOrClone
}

function build_lr-uw8() {
    make
}

function install_lr-uw8() {
    md_ret_files=(
        'uw8_libretro.so'
    )
}

function configure_lr-uw8() {
    mkRomDir "microw8"
    defaultRAConfig "microw8"
    mkUserDir "$md_conf_root/microw8"

    addEmulator 1 "${md_id}" "microw8" "${md_inst}/uw8_libretro.so"
    addSystem "microw8"
}
