vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO alibaba/zvec
    REF v${VERSION}
    SHA512 f3bacaa5f57a48558c11239159dd893f37ae6812c6d0f4ec321adec7df2bfdc6ad40936a36cdd2c333d9e60f0350c1d6278c56522d57ebc398f9ed5721d38ee8
    HEAD_REF main
    PATCHES
        fix-add-library-macro-conflict.patch
        devendoring.patch
        antlr4-13-regen.patch
        fix-fastpfor-includes.patch
        fix-u8string.patch
        fix-rocksdb-unique-ptr.patch
        fix-wal-cstdint.patch
        unofficial-cmake-config.patch
        install-snowball.patch
        fix-glog-0.7-api.patch
        fix-roaring-internal.patch
        fix-arrow26-filereader.patch
)

vcpkg_from_github(
    OUT_SOURCE_PATH RABITQ_SOURCE_PATH
    REPO VectorDB-NTU/RaBitQ-Library
    REF de793e8a978a51a7031efefe96573043e8251bb7
    SHA512 2225852a597f818e975a80db1522dd6000418f3c2f9a5a86b02680974149982082514aecb016cdea9aa72852d92b9fd9b8f4ae812d70e385e667b402b15fb526
    HEAD_REF main
)
file(RENAME "${RABITQ_SOURCE_PATH}" "${SOURCE_PATH}/thirdparty/RaBitQ-Library/RaBitQ-Library-0.7.0")

vcpkg_from_github(
    OUT_SOURCE_PATH LIMONP_SOURCE_PATH
    REPO yanyiwu/limonp
    REF 9d74077dfcdf8073536c97a00bb79d7a3c3fdaba
    SHA512 87d6279af0db03bdf0771910bef8c30138bf5d4439a924af4ce5baa6e131cd8da97e0dc1d3b7e623cbbdc2574730443931bb9300b469e6ea816e91af51a86191
    HEAD_REF master
)
file(RENAME "${LIMONP_SOURCE_PATH}" "${SOURCE_PATH}/thirdparty/limonp/limonp-v1.0.2")

vcpkg_from_github(
    OUT_SOURCE_PATH CPPJIEBA_SOURCE_PATH
    REPO yanyiwu/cppjieba
    REF b3602bef7d1f67521a61788a74fb5801a0e62cd3
    SHA512 b0a914cceabe80f00c827103ec0bb1f2dc54fd5ac7e5906880501289cac3489087655cbdfb65a93977c3ef9f92df23251b97e02cf39c99e7364f2925f8e8fcdc
    HEAD_REF master
)
file(RENAME "${CPPJIEBA_SOURCE_PATH}" "${SOURCE_PATH}/thirdparty/cppjieba/cppjieba-5.6.7")

vcpkg_from_github(
    OUT_SOURCE_PATH SNOWBALL_SOURCE_PATH
    REPO snowballstem/snowball
    REF cd195b51e948a902a4312f023f4a14392516a543
    SHA512 20ec1be37dc4ca137930db952237541aeb5a5c5d14eda76e7a3bc602085a4b42d41157038c915377ef471c7abc873150f918e8a2b4e4315fede1fb10464a23c5
    HEAD_REF master
)
file(REMOVE_RECURSE "${SOURCE_PATH}/thirdparty/snowball/snowball-3.1.1")
file(RENAME "${SNOWBALL_SOURCE_PATH}" "${SOURCE_PATH}/thirdparty/snowball/snowball-3.1.1")

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        -DCMAKE_CXX_STANDARD=20
        # requires std::partial_ordering, std::strong_ordering
        -DCMAKE_CXX_STANDARD_REQUIRED=ON
        # ponytail: linking the all-in-one shared libzvec.so fails with
        # "ld.bfd: failed to set dynamic section sizes: bad value" (too many
        # exported symbols for the dbg/rel dynamic section). Static libs link
        # fine and are all the study project needs.
        -DBUILD_ZVEC_SHARED=OFF
        -DBUILD_ZVEC_AILEGO_SHARED=OFF
        -DBUILD_ZVEC_CORE_SHARED=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME unofficial-zvec
    CONFIG_PATH share/unofficial-zvec
)
vcpkg_cmake_config_fixup(
    PACKAGE_NAME rabitqlib
    CONFIG_PATH lib/cmake/rabitqlib
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share"
                    "${CURRENT_PACKAGES_DIR}/debug/include/include"
                    "${CURRENT_PACKAGES_DIR}/include/include"
                    "${CURRENT_PACKAGES_DIR}/debug/include"
)

vcpkg_install_copyright(
    FILE_LIST
        "${SOURCE_PATH}/LICENSE"
        "${SOURCE_PATH}/thirdparty/snowball/snowball-3.1.1/COPYING"
)
