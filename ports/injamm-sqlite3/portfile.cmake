set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/injamm-sqlite3
    REF 2fa4eecec0511161034920f6bb1eddcd295efdda
    SHA512 76adacee9340355bc0705c3a595b32bca48154e2eb1c758720b89f7695497ac16be4743f793f1996119178bc02c45dda12e8318f028a06272004b5f0f0634fc5
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TEST=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "share/injamm-sqlite3")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug" "${CURRENT_PACKAGES_DIR}/lib")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
