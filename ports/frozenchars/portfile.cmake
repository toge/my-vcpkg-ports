set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/frozenchars
    REF v${VERSION}
    SHA512 e1dc732da6c91b1d153ea9c9e8c0a3e4d9b24ccdf2778121c9a47c28936a5e66643c602afa24ce63818625fbc0c9c371b8f0bbb25b173ac8dc20949cc9364983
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
