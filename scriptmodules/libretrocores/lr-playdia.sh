#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-playdia"
rp_module_desc="Cross-platform Bandai Playdia CD console emulator in Rust "
rp_module_help="ROM Extensions: .cue .zip\n\nCopy playdia ROMs To: ${romdir}/playdia"
rp_module_licence="BSD-3 https://github.com/AloysHF/PlaydiaEmu?tab=BSD-3-Clause-1-ov-file"
rp_module_repo="git https://github.com/AloysHF/PlaydiaEmu.git"
rp_module_section="exp"

function sources_lr-playdia() {
    gitPullOrClone
}

function build_lr-playdia() {
   cargo build -p playdiaemu-libretro --release
    md_ret_require="${md_build}/target/release/libplaydiaemu.so"
}

function install_lr-playdia() {
    md_ret_files=(
        '/target/release/libplaydiaemu.so'
    )
}

function configure_lr-playdia() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "playdia"
		defaultRAConfig "playdia"
    fi

    addEmulator 1 "${md_id}" "playdia" "${md_inst}/libplaydiaemu.so"

    addSystem "playdia"
}
