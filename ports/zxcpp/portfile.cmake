set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO toge/zxcpp
    REF 83089b3465c9843d8b94beda89efa29c0e47682f
    SHA512 7099dced850c87da4e8448fdef2a42e1349cccb5046c350edef57942c2eb4a4eb46fdbb1253ee03f7d86fba6de2eb95591d464d782839ee6da2bb3c99287c217
    HEAD_REF main
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
   OPTIONS
        -DBUILD_TEST=OFF
 )

vcpkg_cmake_install()
vcpkg_cmake_config_fixup(CONFIG_PATH "lib/cmake/zxcpp")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug" "${CURRENT_PACKAGES_DIR}/lib")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
