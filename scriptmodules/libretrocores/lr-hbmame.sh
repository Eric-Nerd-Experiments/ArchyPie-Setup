#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-hbmame"
rp_module_desc="Emulator of homebrew and hacked games for arcade hardware Libretro Core"
rp_module_help="ROM Extension: .zip\n\nCopy hb-MAME ROMs To ${romdir}/hbmame"
rp_module_licence="GPL2 https://github.com/libretro/hbmame-libretro/blob/master/COPYING"
rp_module_repo="git https://github.com/libretro/hbmame-libretro.git master"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-hbmame() {
    gitPullOrClone
}

function build_lr-hbmame() {
 make -f Makefile.libretro
    md_ret_require="${md_build}/hbmame_libretro.so"
}

function install_lr-hbmame() {
    md_ret_files=('hbmame_libretro.so')
}

function configure_lr-hbmame() {

            mkRomDir "hbmame"
            mkUserDir "${biosdir}/hbmame"
            defaultRAConfig "hbmame"

        addEmulator 0 "${md_id}" "hbmame" "${md_inst}/hbmame_libretro.so"
        addSystem "hbmame"
    done
}
