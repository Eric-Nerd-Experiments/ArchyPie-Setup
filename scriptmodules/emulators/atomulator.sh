#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.
rp_module_id="atomulator"
rp_module_desc="Acorn Atom Emulator (hoglet67 Linux i686 Binary)"
rp_module_licence="GPL2 https://githubusercontent.com"
rp_module_repo="file https://github.com/hoglet67/Atomulator/releases/download/1.32-rc4/Atomulator-linux-i686-1.32-rc4.tar.gz"
rp_module_section="exp"
rp_module_flags="!all x86"

function sources_atomulator() {
    downloadAndExtract "$md_repo_url" "$md_build"
}

function install_atomulator() {
    md_ret_files=(
        'Atomulator'
        'roms'
        'ddnoise'
        'mmc'
    )
}

function configure_atomulator() {
    mkRomDir "atom"

    cat > "$md_inst/atomulator.sh" << _EOF_
#!/usr/bin/env bash
cd "$md_inst" || exit 1
./Atomulator "\$@"
_EOF_
    chmod +x "$md_inst/atomulator.sh"

    addEmulator 1 "$md_id" "atom" "$md_inst/atomulator.sh %ROM%"
    addSystem "atom"
}
