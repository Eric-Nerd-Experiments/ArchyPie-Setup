#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-supermodel"
rp_module_desc="Libretro core for Supermodel: Sega Model 3 Emulator"
rp_module_help="ROM Extensions: .zip .7z\n\nCopy model3 ROMs To: ${romdir}/model3"
rp_module_licence="GPL3 https://github.com/libretro/Libretro-Supermodel/blob/master/LICENSE"
rp_module_repo="git https://github.com/libretro/Libretro-Supermodel.git "
rp_module_section="exp"

function sources_lr-supermodel() {
    gitPullOrClone
}

function build_lr-supermodel() {
     make

     md_ret_require="${md_build}/supermodel_libretro.so"
}

function install_lr-supermodel() {
    md_ret_files=(
        'supermodel_libretro.so'
        'Config'
		
    )
}

function configure_lr-supermodel() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "model3"
        defaultRAConfig "model3"
    fi

    addEmulator 1 "${md_id}" "model3" "${md_inst}/supermodel_libretro.so"

    addSystem "model3"
}
