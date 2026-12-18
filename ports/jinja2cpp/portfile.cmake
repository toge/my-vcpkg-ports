vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jinja2cpp/Jinja2Cpp
    REF 462abaf6161cab07fd15d26a4df491a96ab1a3de
    SHA512 a0d4448a5dd98f4e08649392ac05e37fb76454895c5f3cb55232183e9ee965d870c31ccfefa6da03610ce787892a7bbffa57f933ca586160ac39716c6e7170c6
    HEAD_REF master
)

if(VCPKG_LIBRARY_LINKAGE STREQUAL "static")
    set(JINJA2CPP_BUILD_SHARED OFF)
else()
    set(JINJA2CPP_BUILD_SHARED ON)
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DJINJA2CPP_DEPS_MODE=external
        -DJINJA2CPP_BUILD_SHARED=${JINJA2CPP_BUILD_SHARED}
        -DJINJA2CPP_BUILD_TESTS=OFF
        -DJINJA2CPP_STRICT_WARNINGS=OFF
        -DJINJA2CPP_INSTALL=ON
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME jinja2cpp CONFIG_PATH lib/cmake/jinja2cpp)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share"
                    "${CURRENT_PACKAGES_DIR}/debug/include"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")

vcpkg_fixup_pkgconfig()
