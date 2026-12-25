vcpkg_check_linkage(ONLY_DYNAMIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO joanvallve/yaml-schema-cpp
    REF v${VERSION}
    SHA512 6e22178e5cee025cba18f5f1f7cdd334dd12a449dc51a33984aa55ef496e094ee580492c4a04860fc3947e43950335feefefc094f9bdb0cba7d6c0367454ac91
    HEAD_REF main
    PATCHES
        remove-root-dir-for-tests.patch
        fix-windows-build.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCMAKE_CXX_STANDARD=17
        -DBUILD_TESTS=OFF
)
vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    CONFIG_PATH "lib/cmake/yaml-schema-cpp"
)
vcpkg_fixup_pkgconfig()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share"
                    "${CURRENT_PACKAGES_DIR}/debug/include"
)
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
