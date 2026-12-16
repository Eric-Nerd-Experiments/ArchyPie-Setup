#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="iortcw"
rp_module_desc="iortcw: Return to Castle Wolfenstein Port"
rp_module_help="ROM Extensions: .pk3\n\nCopy Return to Castle Wolfenstein Files To: ${romdir}/ports/rtcw/main"
rp_module_licence="GPL3 https://raw.githubusercontent.com/iortcw/iortcw/master/LICENCE.md"
rp_module_repo="git https://github.com/klaussilveira/neortcw.git master"
rp_module_section="opt"
rp_module_flags=""

function depends_iortcw() {
    local depends=(
        'freetype2'
        'graphite'
        'harfbuzz'
        'libjpeg-turbo'
        'libogg'
        'libvorbis'
        'openal'
        'opus'
        'opusfile'
        'pcre'
        'sdl2'
        'zlib'
    )
    getDepends "${depends[@]}"
}

function sources_iortcw() {
    gitPullOrClone
}

function build_iortcw() {
    cmake -B build
    cmake --build build

    md_ret_require=(
        "${md_build}/build/iowolfded.x86_64"
        "${md_build}/build/iowolfet.x86_64"
		"${md_build}/build/iowolfmp.x86_64"
        "${md_build}/build/iowolfsp.x86_64"
    )
}

function install_iortcw() {
 md_ret_files=(
        'build/iowolfded.x86_64'
        'build/iowolfet.x86_64'
		'build/iowolfmp.x86_64'
        'build/iowolfsp.x86_64'
		'build/renderer_et_opengl1_x86_64.so'
		'build/renderer_mp_opengl1_x86_64.so'
		'build/renderer_sp_opengl1_x86_64.so'
		'build/renderer_mp_rend2_x86_64.so'
		'build/renderer_sp_rend2_x86_64.so'
    )
}

function _add_games_iortcw() {
    local cmd="${1}"
    local dir
    local game
    local portname

    declare -A games=(
        ['main/pak0.pk3']="Return to Castle Wolfenstein (SP)"
        ['main/mp_pak0.pk3']="Return to Castle Wolfenstein (MP)"
    )

    for game in "${!games[@]}"; do
        portname="rtcw"
        dir="${romdir}/ports/${portname}/${game%%/*}"
        # Convert Uppercase Filenames To Lowercase
        [[ "${md_mode}" == "install" ]] && changeFileCase "${dir}"
        # Create Launch Scripts For Each Game Found
        if [[ -f "${dir}/${game##*/}" ]]; then
            if [[ "${game##*/}"  == "mp_pak0.pk3" ]]; then
                addPort "${md_id}" "${portname}" "${games[${game}]}" "${cmd}" "iowolfmp.x86_64"
            else
                addPort "${md_id}" "${portname}" "${games[${game}]}" "${cmd}" "iowolfsp.x86_64"
            fi
        fi
    done
}

function configure_iortcw() {
    local portname
    portname="rtcw"

    moveConfigDir "${arpdir}/${md_id}" "${md_conf_root}/${portname}/${md_id}"

    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "ports/${portname}"
        mkRomDir "ports/${portname}/main"

        # Symlink Required Libraries To '${romdir}'
        ln -snf "${md_inst}"*.so "${romdir}/ports/${portname}/main/"
    fi

    local launcher=("${md_inst}/%ROM%.""${md_id}")

    isPlatform "mesa" && launcher+=("+set cl_renderer opengl1")
    isPlatform "kms" && launcher+=("+set r_mode -1" "+set r_customwidth %XRES%" "+set r_customheight %YRES%" "+set r_swapInterval 1")
    isPlatform "x11" && launcher+=("+set r_mode -2" "+set cl_renderer rend2" "+set r_fullscreen 1")

    _add_games_iortcw "${launcher[*]}"
}
