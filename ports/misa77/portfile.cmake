vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO welcome-to-the-sunny-side/misa77
    REF "v${VERSION}"
    SHA512 3e993b56ecaadc6c308f9bafb1e05c6258c42825f6277de80944fdbb0052be4505f8bdeb7cb7bf7343634662372cbd9c05061e27ebe86f8cfe10cedcd02f4f5e
    HEAD_REF main
)

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        cli MISA77_BUILD_CLI
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        ${FEATURE_OPTIONS}
        -DMISA77_BUILD_TESTS=OFF
)

vcpkg_cmake_install()
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
vcpkg_cmake_config_fixup(CONFIG_PATH lib/cmake/misa77)
vcpkg_copy_pdbs()
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
