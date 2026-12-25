#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-zesarpcw"
rp_module_desc="ZEsarPCW — Amstrad PCW libretro core"
rp_module_help="ROM Extensions: .dsk .m3u\n\nCopy PCW ROMs To: ${romdir}/pcw"
rp_module_licence="GPL3 https://github.com/retrodiv/ZEsarPCW-libretro/blob/main/LICENSE"
rp_module_repo="git https://github.com/retrodiv/ZEsarPCW-libretro.git main"
rp_module_section="exp"

function sources_lr-zesarpcw() {
    gitPullOrClone
}

function build_lr-zesarpcw() {
    make
    md_ret_require="${md_build}/zesarpcw_libretro.so"
}

function install_lr-zesarpcw() {
    md_ret_files=(
        'zesarpcw_libretro.so'
        'README.md'
    )
}

function configure_lr-zesarpcw() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "pcw"
        defaultRAConfig "pcw"
    fi

    addEmulator 1 "${md_id}" "pcw" "${md_inst}/zesarpcw_libretro.so"

    addSystem "pcw"
}
