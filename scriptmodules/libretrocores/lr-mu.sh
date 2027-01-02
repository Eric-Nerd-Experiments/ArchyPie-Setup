#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-mu"
rp_module_desc="Palm OS emu - Mu port for libretro"
rp_module_help="ROM Extensions: .prc .pqa .img .zip\n\nCopy your Palm OS roms to $romdir/palmos\n\nThe Palm OS requires the BIOS files palmos41-en-m515.rom (Palm OS 4.1) copied to $biosdir.\n\nOptional BIOS files:\npalmos40-en-m500.rom (Palm OS 4.0)\npalmos52-en-t3.rom (Palm OS 5.2.1)\npalmos60-en-t3.rom (Palm OS 6.0)\nbootloader-dbvz.rom (MC68VZ328 UART Bootloader)"
rp_module_licence="NONCOM https://raw.githubusercontent.com/libretro/Mu/master/readme.md"
rp_module_repo="git https://github.com/libretro/Mu master"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-mu() {
    gitPullOrClone
}

function build_lr-mu() {
    cd libretroBuildSystem
    make clean
    make
    md_ret_require="${md_build}/libretroBuildSystem/mu_libretro.so"
}

function install_lr-mu() {
    md_ret_files=(
	'readme.md'
	'libretroBuildSystem/mu_libretro.so'
    )
}

function configure_lr-mu() {
    mkRomDir "palm"
    defaultRAConfig "palm"

    addEmulator 1 "${md_id}" "palm" "${md_inst}/mu_libretro.so"
    addSystem "palm" "palm" ".prc .pqa .img .zip .rom"
}