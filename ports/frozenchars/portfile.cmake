set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/frozenchars
    REF v${VERSION}
    SHA512 facfb549541edd540fffdc55f7c406784e62384284978993cf43083f823e875be9f1850312bd9104ebf3814db0d4c24b8b5031ffb0bb1640288b0be56ea42ea8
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
