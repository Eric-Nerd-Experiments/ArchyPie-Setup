#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-amiarcadia"
rp_module_desc="A libretro core for emulating Signetics 2650 CPU-based systems, based on DroidArcadia by James Jacobs."
rp_module_help="ROM Extensions: .bin .tvc .zip\n\nCopy Gamemaster ROMs To: ${romdir}/gamate copy BIOS to${biosdir}/gamate  "
rp_module_licence="Non-commercial use only."
rp_module_repo="git https://github.com/warmenhoven/amiarcadia.git main"
rp_module_section="exp"

function sources_lr-amiarcadia() {
    gitPullOrClone
}

function build_lr-amiarcadia() {
    make
    md_ret_require="${md_build}/amiarcadia_libretro.so"
}

function install_lr-amiarcadia() {
    md_ret_files=(
        'amiarcadia_libretro.so'
    )
}

function configure_lr-amiarcadia() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "arcadia"
		defaultRAConfig "arcadia"
    fi

    addEmulator 1 "${md_id}" "arcadia" "${md_inst}/amiarcadia_libretro.so"

    addSystem "arcadia"
}
