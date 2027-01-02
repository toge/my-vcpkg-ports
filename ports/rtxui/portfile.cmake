vcpkg_from_github(
  OUT_SOURCE_PATH SOURCE_PATH
  REPO ArthurSonzogni/RTXUI
  REF "v${VERSION}"
  SHA512 891a517509100393cbf8bd7ece53f23ce4a99a30bced197e2833884c2c0fa5b618a44a4ed0ae09c9edfb46dda9ac175b75a590514ab003a1763b65d480966862
  HEAD_REF main
)

# Upstream supports Windows (MSVC/clang-cl/MinGW); this port is verified with
# x64-mingw-static/dynamic builds and a Wine runtime check.
vcpkg_cmake_configure(
  SOURCE_PATH "${SOURCE_PATH}"
  OPTIONS
    -DRTXUI_BUILD_TESTS=OFF
    -DRTXUI_BUILD_EXAMPLES=OFF
    -DRTXUI_BUILD_FUZZERS=OFF
    -DRTXUI_BUILD_BENCHMARKS=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME rtxui CONFIG_PATH lib/cmake/rtxui)

vcpkg_copy_pdbs()

file(REMOVE_RECURSE
  "${CURRENT_PACKAGES_DIR}/debug/include"
  "${CURRENT_PACKAGES_DIR}/debug/share"
)

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE")
