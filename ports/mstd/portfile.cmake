vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO MAIPA01/mstd
    REF "v${VERSION}"
    SHA512 a49a86afdc63a78765b2e1bb4f40e4d2101fe603b24407eccb008b3349caa8c93b537857ba31fb4d5524bd4de5646102ddcb71a1a9ab0a91d9a51df0b9d049c8
    HEAD_REF main
)

set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DMSTD_FMT_EXTERNAL=ON
        -DMSTD_BUILD_TESTS=OFF
        -DMSTD_BUILD_COVERAGE=OFF
        -DMSTD_BUILD_DOCUMENTATION=OFF
        -DMSTD_ENABLE_CLANG_TIDY=OFF
        -DMSTD_ENABLE_CLANG_FORMAT=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/${PORT}")

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug"
    "${CURRENT_PACKAGES_DIR}/lib"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
