if(VCPKG_TARGET_IS_LINUX OR VCPKG_TARGET_IS_BSD)
    # ponytail: libslz.so crashes after vcpkg RUNPATH rewrite; globally disabling
    # RPATH fixup hides the issue. Revisit if upstream fixes RUNPATH handling.
    # libslz.so is healthy before vcpkg's ELF RUNPATH rewrite and crashes after it.
    set(VCPKG_FIXUP_ELF_RPATH OFF)
endif()

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO wtarreau/libslz
    REF "v${VERSION}"
    SHA512 e23b7042a8ef328a3cda77dd07b2e3016a52ce35ab7be3f46971a1c3338ec7a4b30e9a6fd36e93f67251d235e115dbc63b067b3c896c5001901700d439011220
    HEAD_REF master
    PATCHES
        add-cmake-build.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME unofficial-libslz
    CONFIG_PATH lib/cmake/unofficial-libslz
)

file(REMOVE_RECURSE
    "${CURRENT_PACKAGES_DIR}/debug/include"
    "${CURRENT_PACKAGES_DIR}/debug/share"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
