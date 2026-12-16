#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="mutsu"
rp_module_desc="Mutsu: Fujitsu FM-7, 77AV, & 77AV40 Emulator"
rp_module_help="ROM Extensions: .d77 .t77\n\nCopy FM-7 Games To: ${romdir}/fm7\n\nCopy BIOS Files:\n\nBOOT_BAS.ROM\nBOOT_DOS.ROM\nFBASIC30.ROM\nINITIATE.ROM\nKANJI1.ROM\nSUBSYS_A.ROM\nSUBSYS_B.ROM\nSUBSYS_C.ROM\nSUBSYSCG.ROM\n\nTo: ${biosdir}/fm7"
rp_module_licence="BSD3 https://raw.githubusercontent.com/captainys/77AVEMU/master/LICENSE"
rp_module_repo="git https://github.com/captainys/77AVEMU master"
rp_module_section="exp"
rp_module_flags=""

function depends_mutsu() {
    local depends=(
        'cmake'
        'ninja'
        'sdl2'
    )
    getDepends "${depends[@]}"
}

function install_bin_mutsu() {
aura -A --noconfirm mutsu-git
}

function configure_mutsu() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "fm7"
        mkUserDir "${biosdir}/fm7"
    fi

    addEmulator 0 "${md_id}" "fm7" "/usr/bin/mutsu_cui ${biosdir}/fm7 -FULLSCREEN -FD0 %ROM%"
    addEmulator 0 "${md_id}-tape" "fm7" "/usr/bin/mutsu_cui ${biosdir}/fm7 -FULLSCREEN -AUTOSTARTTAPE -TAPE %ROM%"
	addEmulator 1 "${md_id}-GUI" "fm7" "/usr/bin/mutsu_gui ${biosdir}/fm7 -FULLSCREEN -FD0 %ROM%"
    addEmulator 0 "${md_id}-tape-GUI" "fm7" "/usr/bin/mutsu_gui ${biosdir}/fm7 -FULLSCREEN -AUTOSTARTTAPE -TAPE %ROM%"

    addSystem "fm7"
}
