set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/frozenchars
    REF v${VERSION}
    SHA512 6eac7e0c1a839f4ba146b2721f1aa3a7b7e1e81671cedeab947a720392e45b0ed21325b481dec333422006ff41a88307e6e786af365a239ba5de3f33f7d1bd1e
    HEAD_REF main
)

if("glaze" IN_LIST FEATURES)
    set(GLAZE_OPTION "")
else()
    set(GLAZE_OPTION "-DCMAKE_DISABLE_FIND_PACKAGE_glaze=ON")
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DBUILD_TEST=OFF
        ${GLAZE_OPTION}
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/frozenchars")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug" "${CURRENT_PACKAGES_DIR}/lib")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
