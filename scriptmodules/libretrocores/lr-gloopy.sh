#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gloopy"
rp_module_desc="A Casio Loopy libretro core forked from LoopyMSE."
rp_module_help="ROM Extensions: .bin\n\nCopy loopy ROMs To: ${romdir}/loopy"
rp_module_licence="GPL-3 https://github.com/seriamaugenlicher/gloopy?tab=GPL-3.0-1-ov-file"
rp_module_repo="git https://github.com/seriamaugenlicher/gloopy.git main"
rp_module_section="exp"

function sources_lr-gloopy() {
    gitPullOrClone
}

function build_lr-gloopy() {
   make -f Makefile.libretro
    md_ret_require="${md_build}/gloopy_libretro.so"
}

function install_lr-gloopy() {
    md_ret_files=(
        'gloopy_libretro.so'
    )
}

function configure_lr-gloopy() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "loopy"
		defaultRAConfig "loopy"
    fi

    addEmulator 1 "${md_id}" "loopy" "${md_inst}/gloopy_libretro.so"

    addSystem "loopy"
}
