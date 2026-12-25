#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-mesencece"
rp_module_desc="Multi-system emulator (NES, SNES, GB, GBA, PCE, SMS/GG, WS)  Libretro Core"
rp_module_help="ROM Extensions: .7z .fds .nes .unf .unif .zip\n\nCopy NES ROMs To: ${romdir}/nes\n\nCopy Famicom ROMs To: ${romdir}/fds\n\nCopy BIOS File: disksys.rom To: ${biosdir}/fds\n\nCopy Famicom Disk System BIOS File: disksys.rom To: ${biosdir}/fds\n\nOPTIONAL: Copy HD Packs & Custom Palettes To The Relevant BIOS Directory"
rp_module_licence="GPL3 https://raw.githubusercontent.com/libretro/Mesen/master/LICENSE"
rp_module_repo="git https://github.com/libretro/MesenCE.git master"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-mesence() {
    gitPullOrClone
}

function build_lr-mesence() {
    make -C Libretro clean
    make -C Libretro
    md_ret_require="${md_build}/mesen2_libretro.so"
}

function install_lr-mesence() {
    md_ret_files=('mesen2_libretro.so')
}

function configure_lr-mesence() {
    local systems=(
        'fds'
        'nes'
		'famicom'
        'nesh'
		'nes-unl'
		'nes-hb'
		'pce-cd'
        'pcengine'
        'supergrafx'
		'tg-16'
		'tg-cd'
		'sfc'
        'snes'
        'snesh'
        'snes-unl'
        'snes-hb'
		'gamegear'
		'gamegearh'
		'gamegear-japan'
		'gamegear-hb'
        'mastersystem'
		'mastersystemh'
		'mastersystem-hb'
		'markiii'
		'gb'
        'gbc'
		'gb-japan'
        'gbc-japan'
		'gbh'
        'gbch'
		'gb-unl'
        'gbc-unl'
		'gb-hb'
        'gbc-hb'
		'gba'
		'gbah'
		'gba-japan'
		'gba-unl'
		'gba-hb'
		'ws'
		'wsc'
    )

    if [[ "${md_mode}" == "install" ]]; then
        for system in "${systems[@]}"; do
            mkRomDir "${system}"
            mkUserDir "${biosdir}/${system}"
            defaultRAConfig "${system}"
        done
    fi

    for system in "${systems[@]}"; do
        addEmulator 0 "${md_id}" "${system}" "${md_inst}/mesen2_libretro.so"
        addSystem "${system}"
    done
}
