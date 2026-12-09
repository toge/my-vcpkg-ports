vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO google/jpegli
    REF c7d342c25d3587ac0110c915989ad94f414b6c8d
    SHA512 0eecf49cb8ad94ae7c2d15037e882f7aeec3ef179c8d1ae6dd76e36cb2592aa2f494b5a9295c317984b5e9de41c70e456085765d512b8567cf47752f0a8c7bf0
    HEAD_REF main
    PATCHES
        fix-dependencies.patch
        msvc-remove-libm.patch
)

vcpkg_from_github(
    OUT_SOURCE_PATH LIBJPEG_TURBO_SOURCE_PATH
    REPO libjpeg-turbo/libjpeg-turbo
    REF 8ecba3647edb6dd940463fedf38ca33a8e2a73d1
    SHA512 3b40c10d526350ef61e0ed804b6e33f2ba0393aa31210fd4924f4fd421b84ca842a1e6450f1bcc7a6b01cdb1d3fa11d91fe81552e73913b149a0555bfec19380
    HEAD_REF main
)
file(REMOVE_RECURSE "${SOURCE_PATH}/third_party/libjpeg-turbo")
file(COPY "${LIBJPEG_TURBO_SOURCE_PATH}/" DESTINATION "${SOURCE_PATH}/third_party/libjpeg-turbo")

vcpkg_check_features(OUT_FEATURE_OPTIONS FEATURE_OPTIONS
    FEATURES
        tools JPEGLI_ENABLE_TOOLS
)

if(VCPKG_TARGET_IS_UWP)
    string(APPEND VCPKG_C_FLAGS " /wd4146")
    string(APPEND VCPKG_CXX_FLAGS " /wd4146")
endif()

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        "-DJPEGLI_VERSION=${JPEGXL_VERSION}"
        -DJPEGLI_FORCE_SYSTEM_HWY=ON
        -DJPEGLI_FORCE_SYSTEM_LCMS2=ON
        ${FEATURE_OPTIONS}
        -DJPEGLI_ENABLE_BENCHMARK=OFF
        -DJPEGLI_ENABLE_DOXYGEN=OFF
        -DJPEGLI_ENABLE_FUZZERS=OFF
        -DJPEGLI_ENABLE_JNI=OFF
        -DJPEGLI_ENABLE_MANPAGES=OFF
        -DJPEGLI_ENABLE_OPENEXR=OFF
        -DJPEGLI_ENABLE_SJPEG=OFF
        -DJPEGLI_ENABLE_SKCMS=OFF
        -DJPEGLI_ENABLE_TCMALLOC=OFF
        -DBUILD_TESTING=OFF
        -DCMAKE_FIND_PACKAGE_TARGETS_GLOBAL=ON
        -DJPEGLI_BUNDLE_LIBPNG=OFF
        -DJPEGLI_ENABLE_JPEGLI_LIBJPEG=ON
        -DJPEGLI_INSTALL_JPEGLI_LIBJPEG=ON
        -DJPEGLI_ENABLE_SJPEG=OFF
    MAYBE_UNUSED_VARIABLES
        CMAKE_DISABLE_FIND_PACKAGE_GIF
        CMAKE_DISABLE_FIND_PACKAGE_JPEG
        CMAKE_DISABLE_FIND_PACKAGE_PNG
        CMAKE_DISABLE_FIND_PACKAGE_ZLIB
)

vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()

if("tools" IN_LIST FEATURES)
    vcpkg_copy_tools(TOOL_NAMES cjpegli djpegli AUTO_CLEAN)
endif()

if(VCPKG_LIBRARY_LINKAGE STREQUAL "static")
    vcpkg_replace_string("${CURRENT_PACKAGES_DIR}/include/jpegli/jpegli_cms_export.h" "ifdef JPEGLI_CMS_STATIC_DEFINE" "if 1")
    vcpkg_replace_string("${CURRENT_PACKAGES_DIR}/include/jpegli/jpegli_threads_export.h" "ifdef JPEGLI_THREADS_STATIC_DEFINE" "if 1")
endif()

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
