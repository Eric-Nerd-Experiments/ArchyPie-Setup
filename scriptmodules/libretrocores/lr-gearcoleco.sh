#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gearcoleco"
rp_module_desc="ColecoVision emulator - GearColeco port for libretro."
rp_module_help="ROM Extensions: Coleco: .col .cv .bin .rom .zip .7z\n\nCopy your ColecoVision roms to $romdir/coleco\n\n ADAM: .ddp .dsk .zip .m3u Copy ADAM ROMS to $romdir/adam\n\nCopy the required BIOS files colecovision.rom eos.romwriter.rom wp.rom wp_r80.rom  to $biosdir"
rp_module_licence="GPL3 https://git.libretro.com/libretro/gearcoleco/blob/main/LICENSE"
rp_module_repo="git https://github.com/drhelius/Gearcoleco.git main"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-gearcoleco() {
    gitPullOrClone
}

function build_lr-gearcoleco() {
    cd "platforms/libretro"
    make clean
    make
    md_ret_require="${md_build}/platforms/libretro/gearcoleco_libretro.so"
}

function install_lr-gearcoleco() {
    md_ret_files=(
        'platforms/libretro/gearcoleco_libretro.so'
    )
}

function configure_lr-gearcoleco() {
    local system
    for system in coleco colecoh coleco-proto coleco-sgm coleco-hb adam; do
        mkRomDir "$system"
        defaultRAConfig "$system"
        addEmulator 0 "${md_id}" "$system" "${md_inst}/gearcoleco_libretro.so"
        addSystem "$system"
    done
}
