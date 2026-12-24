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

rp_module_id="lr-scv"
rp_module_desc="An emulator of the EPOCH / YENO Super Cassette Vision, as a Libretro core."
rp_module_help="ROM Extensions: .bin .rom .cart.zip\n\nCopy your Super Cassette Vision roms to $romdir/scv\n\nThe Super Cassette Vision requires the BIOS file upd7801g.s01 copied to $biosdir."
rp_module_licence="GPL-3 https://git.libretro.com/libretro/libretro-emuscv/-/blob/master/licence.txt"
rp_module_repo="git https://git.libretro.com/libretro/libretro-emuscv.git master"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-scv() {
    gitPullOrClone
}

function build_lr-scv() {
  make -f Makefile.libretro
    md_ret_require="${md_build}/emuscv_libretro.so"
}

function install_lr-scv() {
    md_ret_files=(
	'emuscv_libretro.so'
    )
}

function configure_lr-scv() {
    mkRomDir "scv"
    defaultRAConfig "scv"

    addEmulator 1 "${md_id}" "scv" "${md_inst}/emuscv_libretro.so"
    addSystem "scv""
}