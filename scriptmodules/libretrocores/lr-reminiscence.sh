#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-reminiscence"
rp_module_desc="Flashback engine - Gregory Montoir’s Flashback emulator port for libretro"
rp_module_help="ROM Extensions: .map .aba .seq .lev\nAudio Extensions: .mod\nGame dialog: VOICE.VCE\n\nCopy your Flashback game files to $romdir/reminiscence"
rp_module_licence="GPL3"
rp_module_repo="git https://github.com/libretro/REminiscence.git master"
rp_module_section="exp"
rp_module_flags=""

function sources_lr-reminiscence() {
    gitPullOrClone
}

function build_lr-reminiscence() {
    make clean
    make
    md_ret_require="${md_build}/reminiscence_libretro.so"
}

function install_lr-reminiscence() {
    md_ret_files=(
	'README.md'
	'reminiscence_libretro.so'
    )
}

function configure_lr-reminiscence() {
    local script
    setConfigRoot "ports"

    addPort "${md_id}" "reminiscence" "REminiscence" "${md_inst}/reminiscence_libretro.so"
    local file="$romdir/ports/REminiscence.sh"

    cat >"$file" << _EOF_
#!/bin/bash
"$rootdir/supplementary/runcommand/runcommand.sh" 0 _PORT_ reminiscence "$romdir/ports/reminiscence/"
_EOF_
    chown $user:$user "$file"
    chmod +x "$file"

    mkRomDir "ports/reminiscence"
    defaultRAConfig "ports/reminiscence"
}