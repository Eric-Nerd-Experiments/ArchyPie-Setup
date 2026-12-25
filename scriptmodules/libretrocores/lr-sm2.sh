#!/usr/bin/env bash

# This file is part of the ArchyPie project.
#
# Please see the LICENSE file at the top-level directory of this distribution.

rp_module_id="lr-sm2"
rp_module_desc="Libretro core for SM2-Emu, a Sega Model 2 arcade emulator"
rp_module_help="ROM Extensions: .zip .7z\n\nCopy model2 ROMs To: ${romdir}/model2"
rp_module_licence="GPL3 https://github.com/Zer0one/sm2-emu-libretro?tab=GPL-3.0-1-ov-file"
rp_module_repo="git https://github.com/Zer0one/sm2-emu-libretro.git main"
rp_module_section="exp"

function sources_lr-sm2() {
    gitPullOrClone
}

function build_lr-sm2() {
 cmake -S . -B build -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DSM2_BUILD_STANDALONE=OFF \
  -DSM2_BUILD_TESTS=OFF \
  -DSM2_BUILD_LIBRETRO=ON \
  -DSM2_LIBRETRO_VULKAN=ON \
  -DSM2_LIBRETRO_OPENGL=ON \
  -DSM2_LIBRETRO_CHECKS=ON \
  -DSM2_LTO=ON

  cmake --build build --parallel
    md_ret_require="${md_build}/build/libretro/sm2_libretro.so"
}

function install_lr-sm2() {
    md_ret_files=(
        '/build/libretro/sm2_libretro.so'
        'README.md'
		'/data/games.xml'
    )
}

function configure_lr-sm2() {
    if [[ "${md_mode}" == "install" ]]; then
        mkRomDir "model2"
        defaultRAConfig "model2"
    fi

    addEmulator 1 "${md_id}" "model2" "${md_inst}/sm2_libretro.so"

    addSystem "model2"
}
