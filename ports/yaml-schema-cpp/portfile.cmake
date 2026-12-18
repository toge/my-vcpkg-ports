vcpkg_check_linkage(ONLY_DYNAMIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO joanvallve/yaml-schema-cpp
    REF v${VERSION}
    SHA512 123c11f81320681a831f37f07fd3369f3bcc6919bd4f8d635fbb04b6c35a13df575565ab8a23b9c732a5b261534d1bc1b5a4d8d1a25ff89385466fb8c84ed6ab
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
