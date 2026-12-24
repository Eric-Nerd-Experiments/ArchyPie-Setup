#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-gong"
rp_module_desc="Gong PONG Clone Libretro Core"
rp_module_licence="GPL-3"
rp_module_repo="git https://github.com/libretro/gong master"
rp_module_section="opt"

function sources_lr-gong() {
    gitPullOrClone
}

function build_lr-gong() {
    make
    
    md_ret_require="${md_build}/gong.so"
}

function install_lr-gong() {
    md_ret_files=(
        'gong.so'
       
    )
}

function configure_lr-gong() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "ports/gong"
        setConfigRoot "ports"
        defaultRAConfig "gong"
    fi

    addPort "${md_id}" "gong" "Gong" "${md_inst}/gong.so"
}
