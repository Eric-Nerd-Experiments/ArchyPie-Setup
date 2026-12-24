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

rp_module_id="lr-funacan"
rp_module_desc="Funacan is a Libretro core for the Funtech Super A'Can"
rp_module_help="ROM Extensions: .bin .rom .zip\n\nCopy your Super A'Can roms to $romdir/sacan\n\nThe Super A'Can requires the BIOS files internal_68k.bin internal_6502_1.bin internal_6502_2.bin umc6650.bin copied to $biosdir."
rp_module_licence="GPL-3 https://github.com/grgoruzicanin/funacan-libretro/blob/main/LICENSE"
rp_module_repo="git https://github.com/grgoruzicanin/funacan-libretro.git main"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-funacan() {
    gitPullOrClone
}

function build_lr-funacan() {
  make -f Makefile.libretro
    md_ret_require="${md_build}/funacan_libretro.so"
}

function install_lr-funacan() {
    md_ret_files=(
	'funacan_libretro.so'
    )
}

function configure_lr-funacan() {
    mkRomDir "sacan"
    defaultRAConfig "sacan"

    addEmulator 1 "${md_id}" "sacan" "${md_inst}/funacan_libretro.so"
    addSystem "sacan""
}