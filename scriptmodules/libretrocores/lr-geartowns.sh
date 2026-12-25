#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-geartowns"
rp_module_desc="FM Towns emulator Libretro Core"
rp_module_help="ROM Extensions: .cue .d77 .iso .chd .m3u .d88 .hdm .xdf .img .mfm\n\nCopy FM Towns Games To: ${romdir}/fmtowns \n\nCopy BIOS Files: \n\nFMT_DIC.ROM \nFMT_DOS.ROM \nFMT_F20.ROM \nFMT_FNT.ROM \nFMT_SYS.ROM \n\nTo: ${biosdir}/geartowns"
rp_module_licence="GPL3 https://github.com/drhelius/Geartowns/blob/main/LICENSE"
rp_module_repo="git https://github.com/drhelius/Geartowns.git main"
rp_module_section="exp"

function sources_lr-geartowns() {
    gitPullOrClone
}

function build_lr-geartowns() {
    cd "${md_build}"/platforms/libretro
    make 
    md_ret_require="${md_build}/platforms/libretro/geartowns_libretro.so"
}

function install_lr-geartowns() {
    md_ret_files=(
        '${md_build}/platforms/libretro/geartowns_libretro.so'
       
    )
}

function configure_lr-geartowns() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "fmtowns"
		mkUserDir "${biosdir}/geartowns"
        defaultRAConfig "fmtowns"
    fi

    addEmulator 1 "${md_id}" "fmtowns" "${md_inst}/geartowns_libretro.so"

    addSystem "fmtowns"
}
