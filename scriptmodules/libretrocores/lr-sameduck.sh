#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-sameduck"
rp_module_desc="Creatronic MegaDuc Libretro Core"
rp_module_help="ROM Extensions: .bin .zip\n\nCopy Megaduck ROMs To: ${romdir}/megaduck"
rp_module_licence="MIT https://github.com/libretro/sameduck?tab=MIT-1-ov-file"
rp_module_repo="git https://github.com/libretro/sameduck.git SameDuck-libretro"
rp_module_section="opt"

function depends_lr-sameduck() {
    local depends=(
        'glibc'
        'libgl'
        'libglvnd'
        'rgbds'
        'sdl2'
    )
    getDepends "${depends[@]}"
}

function sources_lr-sameduck() {
    gitPullOrClone
}

function build_lr-sameduck() {
    make -C libretro clean
    make -C libretro CONF=release
    md_ret_require="${md_build}/libretro/sameduck_libretro.so"
}

function install_lr-sameduck() {
    md_ret_files=(
        'libretro/sameduck_libretro.so'
        'LICENSE'
    )
}

function configure_lr-sameduck() {
    local systems=(
        'megaduck'      
    )

    if [[ "${md_mode}" == "install" ]]; then
        for system in "${systems[@]}"; do
            mkRomDir "${system}"
            defaultRAConfig "${system}"
        done
    fi

    for system in "${systems[@]}"; do
        addEmulator 1 "${md_id}" "${system}" "${md_inst}/sameduck_libretro.so"
        addSystem "${system}"
    done
}
