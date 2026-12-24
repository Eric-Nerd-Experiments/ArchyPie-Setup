#!/usr/bin/env bash

# This file is part of RetroPie-Extra, a supplement to RetroPie.
# For more information, please visit:
#
# https://github.com/RetroPie/RetroPie-Setup
# https://github.com/Exarkuniv/RetroPie-Extra
#
# See the LICENSE file distributed with this source and at
# https://raw.githubusercontent.com/Exarkuniv/RetroPie-Extra/master/LICENSE
#

rp_module_id="lr-cubspielcom"
rp_module_desc="Pure C99 libretro core for Tiger Game.com (Sharp SM8521), ported from Cub Spiele.Com"
rp_module_help="ROM Extensions: .bin .rom .cart.zip\n\nCopy your Game.com roms to $romdir/gamecom\n\nThe Game.com requires the BIOS file gamecom.zip copied to $biosdir."
rp_module_licence="BSD-3-Clause https://github.com/ONLYUSEmeFEET/cubspielecom-libretro?tab=License-1-ov-file"
rp_module_repo="git https://github.com/ONLYUSEmeFEET/cubspielecom-libretro.git main"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-cubspielcom() {
    gitPullOrClone
}

function build_lr-cubspielcom() {
  make -f Makefile.libretro
    md_ret_require="${md_build}/cubspielecom_libretro.so"
}

function install_lr-cubspielcom() {
    md_ret_files=(
	'cubspielecom_libretro.so'
    )
}

function configure_lr-cubspielcom() {
    mkRomDir "gamecom"
    defaultRAConfig "gamecom"

    addEmulator 1 "${md_id}" "gamecom" "${md_inst}/cubspielecom_libretro.so"
    addSystem "gamecom""
}