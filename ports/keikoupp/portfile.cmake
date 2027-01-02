set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/keikoupp
    REF 49f38b7f543fdba75b616416128ffe7d6a1ab7d6
    SHA512 6a2b080cefb96cfddfdf12f877fb95c6f8e8211867015246a94e70dc6cd40901463aecb74e6d52f930ad662bf343923084a008c17b268b1f12db9f2775238d50
    HEAD_REF master
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DKEIKOUPP_BUILD_TESTS=OFF
        -DKEIKOUPP_INSTALL=ON
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/keikoupp")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug" "${CURRENT_PACKAGES_DIR}/lib")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
