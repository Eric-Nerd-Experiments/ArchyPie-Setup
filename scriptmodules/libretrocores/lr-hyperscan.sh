#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-hyperscan"
rp_module_desc="Cross-platform Mattel HyperScan emulator in Rust"
rp_module_help="ROM Extensions: .cue .zip\n\nCopy hyperscan ROMs To: ${romdir}/hyperscan"
rp_module_licence="BSD-3 https://github.com/AloysHF/HyperScanEmu?tab=BSD-3-Clause-1-ov-file"
rp_module_repo="git https://github.com/AloysHF/HyperScanEmu.git"
rp_module_section="exp"

function sources_lr-hyperscan() {
    gitPullOrClone
}

function build_lr-hyperscan() {
   cargo build -p hyperscanemu-libretro --release
    md_ret_require="${md_build}/target/release/libhyperscanemu.so"
}

function install_lr-hyperscan() {
    md_ret_files=(
        '/target/release/libhyperscanemu.so'
    )
}

function configure_lr-hyperscan() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "hyperscan"
		defaultRAConfig "hyperscan"
    fi

    addEmulator 1 "${md_id}" "hyperscan" "${md_inst}/libhyperscanemu.so"

    addSystem "hyperscan"
}
