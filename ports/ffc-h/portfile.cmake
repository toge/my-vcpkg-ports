set(VCPKG_BUILD_TYPE release) # header only library
vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kolemannix/ffc.h
    REF "v${VERSION}"
    SHA512 6b52de833377666488705c14937e9b0a9c5f053caf03ac01ae4f20e36e0d0de5d12203f85518d4e392ce9e74fd8ec07e27263e8ae286cf3c76d6268acc0f9d6e
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(PACKAGE_NAME ffc CONFIG_PATH lib/cmake/ffc)
file(COPY "${CMAKE_CURRENT_LIST_DIR}/ffcConfig.cmake" DESTINATION "${CURRENT_PACKAGES_DIR}/share/ffc/")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share" "${CURRENT_PACKAGES_DIR}/lib")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE-APACHE" "${SOURCE_PATH}/LICENSE-BOOST" "${SOURCE_PATH}/LICENSE-MIT")
