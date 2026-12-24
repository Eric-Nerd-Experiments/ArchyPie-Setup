#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gam8"
rp_module_desc="Bit Corporation Gamate Libretro Core"
rp_module_help="ROM Extensions: .bin .zip\n\nCopy Gamemaster ROMs To: ${romdir}/gamate copy BIOS to${biosdir}/gamate  "
rp_module_licence="GPL2 https://github.com/RetrogamingNaBalkone/gam8-libretro?tab=GPL-2.0-1-ov-file"
rp_module_repo="git https://github.com/RetrogamingNaBalkone/gam8-libretro.git main"
rp_module_section="exp"

function sources_lr-gam8() {
    gitPullOrClone
}

function build_lr-gam8() {
    make
    md_ret_require="${md_build}/dist/unix/gam8_libretro.so"
}

function install_lr-gam8() {
    md_ret_files=(
        '/dist/unix/gam8_libretro.so'
    )
}

function configure_lr-gam8() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "gamate"
		mkUserDir "${biosdir}/gamate"
        defaultRAConfig "gamate"
    fi

    addEmulator 1 "${md_id}" "gamate" "${md_inst}/gam8_libretro.so"

    addSystem "gamate"
}
