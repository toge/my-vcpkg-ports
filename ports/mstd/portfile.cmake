vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO MAIPA01/mstd
    REF "v${VERSION}"
    SHA512 28d6a4bb993a23ae4e3395fe42a3b4ca61bbf02378d519bb09a09eb24477c3fb57cd437cc32c349159ec14602847a67f3259327995037cdc925d4bcaa5b32e6f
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
