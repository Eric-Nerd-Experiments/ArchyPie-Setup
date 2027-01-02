#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="caveexpress"
rp_module_desc="Cave Express - Physics-Based 2D Platformer"
rp_module_licence="GPL3 https://raw.githubusercontent.com/mgerhardy/caveexpress/master/gpl-3.0.txt"
rp_module_repo="git http://github.com/mgerhardy/caveexpress.git"
rp_module_section="exp"
rp_module_flags=""

function depends_caveexpress() {
    getDepends box2d yajl glm gtest sqlite  ncurses5-compat-libs 
}

function sources_caveexpress() {
    gitPullOrClone 
}

function build_caveexpress() {
    mkdir "$md_build/build"
    cd "$md_build/build"
    cmake -DCMAKE_POLICY_VERSION_MINIMUM=3.5 -DCMAKE_INSTALL_PREFIX="$md_inst" ..
    make
}

function install_caveexpress() {
    cd "$md_build/build"
    make install
}

function configure_caveexpress() {
    mkRomDir "ports"
    moveConfigDir "$home/.caveexpress" "$configdir/caveexpress"
    addPort "$md_id" "caveexpress" "Cave Express - Physics-Based 2D Platformer" "$md_inst/games/caveexpress"
}
