vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jwmcglynn/tiny-skia-cpp
    REF 0e2d159d13e6dbe574e5562c5a258b85c9f5f2cb
    SHA512 a1cd5bc0dcfb0e98764e898edb98e279b0ee80c8b53fdf05fe95147a7ebac8f35eecbbf32d935f9e6980767e7629b06cca8d17f04211bd0cff3f5b7f256c720d
    PATCHES
        fix-cmake.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DTINY_SKIA_BUILD_EXAMPLES=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(CONFIG_PATH share/unofficial-tiny-skia-cpp PACKAGE_NAME unofficial-tiny-skia-cpp)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/include/tiny_skia/path64/tests"
    "${CURRENT_PACKAGES_DIR}/include/tiny_skia/pipeline/tests"
    "${CURRENT_PACKAGES_DIR}/include/tiny_skia/scan/tests"
    "${CURRENT_PACKAGES_DIR}/include/tiny_skia/shaders/tests"
    "${CURRENT_PACKAGES_DIR}/include/tiny_skia/wide/tests"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
