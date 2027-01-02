#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-lisaem"
rp_module_desc="libretro core for The first fully functional Lisa Emulator"
rp_module_help="ROM Extensions: .dc42 .image .dc .img .dsk .m3u\n\nCopy lisa ROMs To: ${romdir}/lisa BIOS to ${biosdir}/lisa"
rp_module_licence="https://github.com/WizzardSK/lisaem-libretro/blob/libretro/LICENSE.txt"
rp_module_repo="git https://github.com/WizzardSK/lisaem-libretro.git libretro"
rp_module_section="exp"

function sources_lr-lisaem() {
    gitPullOrClone
}

function build_lr-lisaem() {
    make -f Makefile.libretro clean
    make -f Makefile.libretro
    md_ret_require="${md_build}/lisaem_libretro.so"
}

function install_lr-lisaem() {
    md_ret_files=(
        'lisaem_libretro.so'
        'README.md'
    )
}

function configure_lr-lisaem() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "lisa"
		mkUserDir "${biosdir}/lisa"
        defaultRAConfig "lisa"
    fi

    addEmulator 1 "${md_id}" "lisa" "${md_inst}/lisaem_libretro.so"

    addSystem "lisa"
}
