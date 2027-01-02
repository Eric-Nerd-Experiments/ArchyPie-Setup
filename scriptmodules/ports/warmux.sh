#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="warmux"
rp_module_desc="Warmux - Worms Clone"
rp_module_licence="GPL2 https://raw.githubusercontent.com/yeKcim/warmux/master/LICENSE"
rp_module_section="exp"
rp_module_flags=""

function install_bin_warmux() {
    aura -A --noconfirm warmux
}

function configure_warmux() {
    addPort "$md_id" "warmux" "warmux" "/usr/bin/warmux"
}