#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-galaxy"
rp_module_desc="Libretro emulation backend for the Galaksija retro computer"
rp_module_help="ROM Extensions: .gal\n\nCopy Galaksija ROMs To: ${romdir}/galaksija  Optional BIOS Files CHRGEN.BIN ROM1.BIN ROM2.BIN to ${biosdir}/galaksija "
rp_module_licence="mixed"
rp_module_repo="git https://github.com/libretro/galaxy-libretro.git main"
rp_module_section="exp"

function sources_lr-galaxy() {
    gitPullOrClone
}

function build_lr-galaxy() {
    make 
    md_ret_require="${md_build}/galaksija_libretro.so"
}

function install_lr-galaxy() {
    md_ret_files=(
        'galaksija_libretro.so'
        'README.md'
    )
}

function configure_lr-galaxy() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "galaksija"
		mkUserDir "${biosdir}/galaksija"
        defaultRAConfig "galaksija"
    fi

    addEmulator 1 "${md_id}" "galaksija" "${md_inst}/galaksija_libretro.so"

    addSystem "galaksija"
}
