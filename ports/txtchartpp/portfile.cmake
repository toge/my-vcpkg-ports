set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/txtchartpp
    REF 24c3de3710549bbf6a3afd98c2f1a9fe1c084089
    SHA512 957946c0532618e6dd568748a3e5c7c6dfd60c4ef62b3e56b26d0d83b9e62f536df05fed8e5de3cfea6a4521c82a31fe125e4a2c9a16a32361547c5415a530c0
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DTXTCHARTPP_BUILD_TESTS=OFF
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/txtchartpp")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug" "${CURRENT_PACKAGES_DIR}/lib")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
