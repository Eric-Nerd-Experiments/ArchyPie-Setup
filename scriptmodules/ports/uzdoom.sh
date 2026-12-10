#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="uzdoom"
rp_module_desc="UZDoom: Enhanced Doom Port"
rp_module_licence="GPL3 https://raw.githubusercontent.com/UZDoom/UZDoom/refs/heads/trunk/LICENSE"
rp_module_repo="git https://github.com/coelckers/uzdoom :_get_branch_uzdoom"
rp_module_section="opt"
rp_module_flags="!all 64bit"


function depends_uzdoom() {
    local depends=(
        'alsa-lib'
        'bzip2'
        'clang'
        'cmake'
        'fluidsynth'
        'gtk3'
        'libjpeg-turbo'
        'libsndfile'
        'libvpx'
        'lld'
        'mpg123'
        'ninja'
        'openal'
        'openmp'
        'sdl2'
        'zlib'
    )
    getDepends "${depends[@]}"
}

function sources_uzdoom() {
    gitPullOrClone
}


function build_uzdoom() {
    mkdir build
	cd build
	cmake \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
    -G Ninja \
    ..
  cmake --build .
    md_ret_require="${md_build}/build/${md_id}"
}

function install_uzdoom() {
    md_ret_files=(
        'build/brightmaps.pk3'
        'build/fm_banks'
        'build/game_support.pk3'
        'build/game_widescreen_gfx.pk3'
        'build/uzdoom'
        'build/uzdoom.pk3'
        'build/lights.pk3'
        'build/soundfonts'
        'docs'
    )

}

function configure_uzdoom() {
    local portname
    portname="doom"

    moveConfigDir "${arpdir}/${md_id}" "${md_conf_root}/${portname}/${md_id}"

    if [[ "${md_mode}" == "install" ]]; then
        local dirs=(
            'addons'
            'addons/bloom'
            'addons/brutal'
            'addons/hell'
            'addons/lost'
            'addons/masterlevels'
            'addons/misc'
            'addons/nerve'
            'addons/perdition'
            'addons/sigil'
            'addons/strain'
            'chex'
            'doom1'
            'doom2'
            'finaldoom'
            'freedoom'
            'hacx'
            'heretic'
            'legacy'
            'square'
            'strife'
            'urban'
            'wboa'
        )
        mkRomDir "ports/${portname}"
        for dir in "${dirs[@]}"; do
            mkRomDir "ports/${portname}/${dir}"
        done

        # Create Default Config File
        cat > "${md_conf_root}/${portname}/${md_id}/uzdoom.ini" << _INI_
[IWADSearch.Directories]
Path=\$DOOMWADDIR/doom1
Path=\$DOOMWADDIR/doom2
Path=\$DOOMWADDIR/chex
Path=\$DOOMWADDIR/finaldoom
Path=\$DOOMWADDIR/freedoom
Path=\$DOOMWADDIR/hecx
Path=\$DOOMWADDIR/heretic
Path=\$DOOMWADDIR/strife
Path=\$DOOMWADDIR/wboa

[FileSearch.Directories]
Path=\$DOOMWADDIR/addons/bloom
Path=\$DOOMWADDIR/addons/brutal
Path=\$DOOMWADDIR/addons/masterlevels
Path=\$DOOMWADDIR/addons/misc
Path=\$DOOMWADDIR/addons/nerve
Path=\$DOOMWADDIR/addons/sigil
Path=\$DOOMWADDIR/addons/strain

[SoundfontSearch.Directories]
Path=\$PROGDIR/fm_banks
Path=\$PROGDIR/soundfonts
Path=/usr/share/fm_banks
Path=/usr/share/soundfonts
_INI_
        chown "${__user}":"${__group}" "${md_conf_root}/${portname}/${md_id}/uzdoom.ini"

        # Create A Launcher Script
        local launcher_prefix="DOOMWADDIR=${romdir}/ports/${portname}"
        local params=("-fullscreen")

        # FluidSynth Is Too Memory/CPU Intensive, Use OPL Emulation For MIDI
        if isPlatform "arm"; then
            params+=("+set snd_mididevice -3")
        fi

        if isPlatform "kms"; then
            params+=("-width %XRES%" "-height %YRES%")
        fi

        cat > "${md_inst}/${md_id}.sh" << _EOF_
#!/usr/bin/env bash
${launcher_prefix} ${md_inst}/${md_id} -iwad \${*} ${params[*]}
_EOF_
        chmod +x "${md_inst}/${md_id}.sh"

        # Get Shareware Data If Required
        _game_data_lr-prboom
    fi

    _add_games_lr-prboom "${md_inst}/${md_id}.sh %ROM%"
}
