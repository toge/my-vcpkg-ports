vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO MAIPA01/mstd
    REF "v${VERSION}"
    SHA512 0f928f798b423d9862dfaa591acb5cf89cc392149a695c9fe1a29c9daa7e52c726f428cce780b7389139597f41993848a4ccaaa7e43151ef62e41f314671184e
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
