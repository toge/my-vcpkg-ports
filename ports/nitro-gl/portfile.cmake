vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO micro-gl/nitro-gl
    REF 5366d44fb078acdde9f574e22a76d7802f42ee9f
    SHA512 5700959afeba733a107b307a0f796002df7efbb459e7297a1f1ab5d0689ae33d25d80dbf672772471a8852bc2b60583079865e740fb275cdb302645913f71a9f
    HEAD_REF main
)

vcpkg_replace_string("${SOURCE_PATH}/CMakeLists.txt" "add_subdirectory(examples)" "")

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME nitrogl CONFIG_PATH "share/nitrogl/cmake")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.MD")
