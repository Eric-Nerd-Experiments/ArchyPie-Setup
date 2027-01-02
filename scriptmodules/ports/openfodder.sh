#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="openfodder"
rp_module_desc="OpenFodder - Cannon Fodder Engine"
rp_module_licence="GPL3 https://raw.githubusercontent.com/OpenFodder/openfodder/master/gpl-3.0.txt"
rp_module_repo="git https://github.com/OpenFodder/openfodder.git"
rp_module_section="exp"
rp_module_flags=""

function sources_openfodder() {
    gitPullOrClone
	git submodule update --init --recursive
}

function build_openfodder() {
 
    cmake -B build -G Ninja -DCMAKE_TOOLCHAIN_FILE="$PWD/build/vcpkg-tool/scripts/buildsystems/vcpkg.cmake" -DCMAKE_INSTALL_PREFIX="$md_inst"
    cmake --build build

    # On Linux, CMake places the binary in the build dir (not Run/)
    md_ret_require="build/openfodder"
}

function install_openfodder() {
    # Copy the binary from the build dir, and game assets from the source tree
    cp "$md_build/openfodder/build/openfodder" "$md_inst/OpenFodder"
    chmod +x "$md_inst/OpenFodder"
    cp -r "$md_build/openfodder/Run/Campaigns" "$md_inst/"
    cp -r "$md_build/openfodder/Run/Data" "$md_inst/"
    mkdir -p "$md_inst/Saves"
}

function configure_openfodder() {

    mkRomDir "ports/$md_id"
    mkUserDir "$configdir/$md_id"

    ln -sf "$md_inst/Data" "$romdir/ports/$md_id/"
    moveConfigDir "$md_inst/Saves" "$configdir/$md_id"

    chown -R "$user:$user" "$romdir/ports/$md_id"

    addPort "$md_id" "openfodder" "OpenFodder - Cannon Fodder Engine" \
        "pushd $md_inst; $md_inst/OpenFodder; popd"
}
