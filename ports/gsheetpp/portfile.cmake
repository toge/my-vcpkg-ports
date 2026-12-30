vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/gsheetpp
    REF f23ee7d0bb980fb5074646479cb25e3756277bdb
    SHA512 4cf9a9e61a405392721cfa71bda043324266852f73a6a940568b15d6e407aa1b2c64e74688ad5cf62936dec03b72f8eed6d7827353e4cce9d9b9ecd8544fe31a
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TEST=OFF
        -DBUILD_EXAMPLE=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/gsheetpp")

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug/include"
    "${CURRENT_PACKAGES_DIR}/debug/share"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
