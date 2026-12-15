#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="simcoupe"
rp_module_desc="SimCoupe: SAM Coupé Emulator"
rp_module_help="ROM Extensions: .dsk .mgt .sad .sbt\n\nCopy SAM Coupé Games To: ${romdir}/samcoupe"
rp_module_licence="GPL2 https://raw.githubusercontent.com/simonowen/simcoupe/master/License.txt"
rp_module_repo="file https://github.com/simonowen/simcoupe/releases/download/v1.2.17/simcoupe_1.2.17_linux_amd64.tar.gz"
rp_module_section="opt"
rp_module_flags=""

function depends_simcoupe() {
    local depends=(
        'bzip2'
        'cmake'
        'ninja'
        'sdl2'
        'zlib'
    )
    getDepends "${depends[@]}"
}

function install_bin_simcoupe() {
downloadAndExtract "${md_repo_url}"  "${md_build}"
mv "$md_build/simcoupe_1.2.17_linux_amd64/*" "${md_inst}"
}

function configure_simcoupe() {
    mkRomDir "samcoupe"

    moveConfigDir "${arpdir}/${md_id}" "${md_conf_root}/samcoupe/${md_id}"

    addEmulator 1 "${md_id}" "samcoupe" "${md_inst}/${md_id} autoboot -disk1 %ROM% -fullscreen"

    addSystem "samcoupe"
}
