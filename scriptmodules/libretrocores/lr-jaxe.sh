#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-jaxe"
rp_module_desc="A fully-featured, cross platform XO-CHIP/S-CHIP/CHIP-8 emulator written in C and SDL. Libretro"
rp_module_help="ROM Extensions: .ch8\n\nCopy Chip-8 ROMs To: ${romdir}/lr-jaxe"
rp_module_licence="https://github.com/WizzardSK/jaxe-libretro?tab=License-1-ov-file"
rp_module_repo="git https://github.com/seriamaugenlicher/gloopy.git main"
rp_module_section="exp"

function sources_lr-jaxe() {
    gitPullOrClone
}

function build_lr-jaxe() {
   make -f Makefile.libretro
    md_ret_require="${md_build}/jaxe_libretro.so"
}

function install_lr-jaxe() {
    md_ret_files=(
        'jaxe_libretro.so'
    )
}

function configure_lr-jaxe() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "chip8"
		defaultRAConfig "chip8"
    fi

    addEmulator 1 "${md_id}" "chip8" "${md_inst}/jaxe_libretro.so"

    addSystem "chip8"
}
