#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gmaestro"
rp_module_desc="Hartung Game Master Libretro Core"
rp_module_help="ROM Extensions: .bin .zip\n\nCopy Gamemaster ROMs To: ${romdir}/gmaster copy BIOS to${biosdir}/gmaster  "
rp_module_licence="GPL2 https://github.com/RetrogamingNaBalkone/GMaestro?tab=GPL-2.0-1-ov-file"
rp_module_repo="git https://github.com/RetrogamingNaBalkone/GMaestro.git main"
rp_module_section="main"

function sources_lr-gmaestro() {
    gitPullOrClone
}

function build_lr-gmaestro() {
    make
    md_ret_require="${md_build}/dist/unix/gmaestro_libretro.so"
}

function install_lr-gmaestro() {
    md_ret_files=(
        '/dist/unix/gmaestro_libretro.so'
    )
}

function configure_lr-gmaestro() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "gmaster"
		mkUserDir "${biosdir}/gmaster"
        defaultRAConfig "gmaster"
    fi

    addEmulator 1 "${md_id}" "gmaster" "${md_inst}/gmaestro_libretro.so"

    addSystem "gmaster"
}
