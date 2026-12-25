#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gsplus"
rp_module_desc="libretro core for Cross-platform Apple IIgs emulator and tools based on KEGS"
rp_module_help="ROM Extensions: .po .nib .woz .d13 .hdv .do .img .dsk .m3u\n\nCopy Apple II GS ROMs To: ${romdir}/apple2gs BIOS to ${biosdir}/gsplus"
rp_module_licence="https://github.com/WizzardSK/gsplus-libretro/blob/libretro/LICENSE"
rp_module_repo="git https://github.com/WizzardSK/gsplus-libretro.git libretro"
rp_module_section="exp"

function sources_lr-gsplus() {
    gitPullOrClone
}

function build_lr-gsplus() {
    make -f Makefile.libretro clean
    make -f Makefile.libretro
    md_ret_require="${md_build}/gsplus_libretro.so"
}

function install_lr-gsplus() {
    md_ret_files=(
        'gsplus_libretro.so'
        'README.md'
    )
}

function configure_lr-gsplus() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "apple2gs"
		mkUserDir "${biosdir}/gsplus"
        defaultRAConfig "apple2gs"
    fi

    addEmulator 1 "${md_id}" "apple2gs" "${md_inst}/gsplus_libretro.so"

    addSystem "apple2gs"
}
