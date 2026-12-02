# 上流リポジトリにライセンスファイルが存在しないため、copyright チェックをスキップする
set(VCPKG_POLICY_SKIP_COPYRIGHT_CHECK enabled)

vcpkg_from_github(
  OUT_SOURCE_PATH SOURCE_PATH
  REPO GitHub30/gemini4-neon-qr-scan
  REF 828e19485805877f2ee76262aec953309ef6bd04
  SHA512 973c72621709dcc7808cfcf924a673ab5b28224507193fe01150eba1bce85ebb16e3e6383e217872312d41eef84f56b3ab971afa6def9b4c0fc6a58d599e0176
  HEAD_REF main
  PATCHES
    add-install-rules.patch
)

vcpkg_cmake_configure(
  SOURCE_PATH "${SOURCE_PATH}"
  OPTIONS
    -DNEONQR_BUILD_TESTS=OFF
    -DNEONQR_BUILD_BENCHMARKS=OFF
    -DNEONQR_NATIVE_SIMD=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME neonqr CONFIG_PATH share/neonqr)

vcpkg_copy_pdbs()

file(REMOVE_RECURSE
  "${CURRENT_PACKAGES_DIR}/debug/include"
  "${CURRENT_PACKAGES_DIR}/debug/share"
)
