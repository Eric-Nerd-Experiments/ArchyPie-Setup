#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-x16"
rp_module_desc="libretro core for Commander X16 8-bit computer"
rp_module_help="ROM Extensions: .img .prg .crt .bas .zip\n\nCopy x16 ROMs To: ${romdir}/x16"
rp_module_licence="BSD-2 https://github.com/WizzardSK/x16emu-libretro/blob/libretro/LICENSE"
rp_module_repo="git https://github.com/WizzardSK/x16emu-libretro.git libretro"
rp_module_section="exp"

function sources_lr-x16() {
    gitPullOrClone
}

function build_lr-x16() {
    make -f Makefile.libretro clean
    make -f Makefile.libretro
    md_ret_require="${md_build}/x16emu_libretro.so"
}

function install_lr-x16() {
    md_ret_files=(
        'x16emu_libretro.so'
        'README.md'
    )
}

function configure_lr-x16() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "x16"
		mkUserDir "${biosdir}/x16"
        defaultRAConfig "x16"
    fi

    addEmulator 1 "${md_id}" "x16" "${md_inst}/x16emu_libretro.so"

    addSystem "x16"
}
