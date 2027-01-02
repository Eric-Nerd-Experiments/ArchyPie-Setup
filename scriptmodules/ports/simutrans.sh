#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="simutrans"
rp_module_desc="Simutrans - freeware and open-source transportation simulator"
rp_module_licence="GPL2 https://raw.githubusercontent.com/aburch/simutrans/master/LICENSE.txt"
rp_module_section="exp"
rp_module_flags=""


function install_bin_simutrans() {
    pacmanInstall simutrans
}

function configure_simutrans() {
    moveConfigDir "$home/.simutrans" "$md_conf_root/$md_id"
    addPort "$md_id" "simutrans" "Simutrans - transportation simulator" "XINIT: /usr/bin/simutrans  -fullscreen -res 4"
}