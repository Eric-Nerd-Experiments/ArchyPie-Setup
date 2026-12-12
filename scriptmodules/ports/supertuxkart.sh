#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="supertuxkart"
rp_module_desc="SuperTuxKart: 3D Kart Racing Game Featuring Tux & Friends"
rp_module_licence="GPL3 https://raw.githubusercontent.com/supertuxkart/stk-code/master/COPYING"
rp_module_section="opt"

function _update_hook_supertux() {
    # to show as installed in ArchyPie-setup 5.x
    hasPackage supertuxkart && mkdir -p "$md_inst"
}

function install_bin_supertuxkart() {
    pacmanInstall supertuxkart
}

function configure_supertuxkart() {
    local portname
    portname="supertuxkart"

    moveConfigDir "${arpdir}/${md_id}" "${md_conf_root}/${md_id}/"

    addPort "${md_id}" "${portname}" "SuperTuxKart" "usr/bin/${md_id} --fullscreen"
}
