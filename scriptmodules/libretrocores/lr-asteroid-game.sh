#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-asteroid-game"
rp_module_desc="An asteroids clone written in C for LibRetro."
rp_module_licence="GPL-3 https://github.com/ericabxy/lr-asteroid-game?tab=GPL-3.0-1-ov-file"
rp_module_repo="git https://github.com/ericabxy/lr-asteroid-game.git main"
rp_module_section="opt"

function sources_lr-asteroid-game() {
    gitPullOrClone
}

function build_lr-asteroid-game() {
    make CC=gcc-9 CXX=g++-9 
    
    md_ret_require="${md_build}/asteroid_game_libretro.so"
}

function install_lr-asteroid-game() {
    md_ret_files=(
        'asteroid_game_libretro.so'
       
    )
}

function configure_lr-asteroid-game() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "ports/asteroid"
        setConfigRoot "ports"
        defaultRAConfig "asteroid"
    fi

    addPort "${md_id}" "asteroid" "asteroid" "${md_inst}/asteroid_game_libretro.so"
}
