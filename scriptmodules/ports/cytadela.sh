#!/usr/bin/env bash

# This file is part of The RetroPie Project
#
# The RetroPie Project is the legal property of its developers, whose names are
# too numerous to list here. Please refer to the COPYRIGHT.md file distributed with this source.
#
# See the LICENSE.md file at the top-level directory of this distribution and
# at https://raw.githubusercontent.com/RetroPie/RetroPie-Setup/master/LICENSE.md
#

rp_module_id="cytadela"
rp_module_desc="Cytadela project - a conversion of an Amiga first person shooter"
rp_module_licence="GNU http://cytadela.sourceforge.net/license.php"
rp_module_section="exp"
rp_module_flags="noinstclean"


function sources_cytadela() {
	wget https://sourceforge.net/projects/cytadela/files/cytadela/1.1.0/cytadela-1.1.0.tar.bz2
	tar -xf cytadela-1.1.0.tar.bz2
}
function build_cytadela() {
	cd cytadela-1.1.0
	./configure
 	make
	make install 

	md_ret_require=(
	)
}

function install_cytadela(){
	md_ret_files=(
	)
}

function configure_cytadela() {
   # moveConfigDir "$home/.cytadela" "$md_conf_root/$md_id"

    addPort "$md_id" "cytadela" " Cytadela clone" "XINIT:/usr/local/bin/cytadela"
}