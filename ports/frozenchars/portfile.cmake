set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/frozenchars
    REF v${VERSION}
    SHA512 1cb22095db62b2b2a3c523970435411d65d1a8c83d44b80714df08ee80257404b661d2188c0469d0e33f426142c585785c0d0d50b9fb8321f10feb79faaad3e7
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
