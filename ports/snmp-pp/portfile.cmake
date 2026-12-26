vcpkg_download_distfile(ARCHIVE
    URLS "https://www.agentpp.com/download/snmp++-${VERSION}.tar.gz"
    FILENAME "snmp++-${VERSION}.tar.gz"
    SHA512 c1fb3c04bc2be63ea13264e183fa2e0993713f513d59bf9484a99964fdde87a887a96a3eca33aef6f62db022968e6ee8a32bb80b3ddd9af2ec82291803f7dd09
    # agentpp.com responds with the nonstandard "Content-Encoding: x-identity",
    # which curl rejects (error 61) when it requests decompression. Ask for
    # identity so downloaders that would negotiate compression still work.
    HEADERS "Accept-Encoding: identity"
)

vcpkg_extract_source_archive(
    SOURCE_PATH
    ARCHIVE "${ARCHIVE}"
    PATCHES
        fix-cmake.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    DISABLE_PARALLEL_CONFIGURE
    OPTIONS
        -DOPTION_SNMPv3=ON
        -DOPTION_IPv6=ON
        -DOPTION_THREADS=ON
        -DOPTION_NAMESPACE=ON
        -DOPTION_LOGGING=ON
        -DOPTION_OPENSSL=ON
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME snmp++ CONFIG_PATH lib/cmake/snmp++)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

# Extract license from source file (Snmp++ has no separate LICENSE file)
file(READ "${SOURCE_PATH}/src/address.cpp" ADDRESS_CPP_CONTENT)
string(REGEX MATCH [[/\*=====.+=====\*/]] LICENSE_CONTENT "${ADDRESS_CPP_CONTENT}")
if(LICENSE_CONTENT STREQUAL "")
    # fallback: use first 100 lines of address.cpp header
    string(SUBSTRING "${ADDRESS_CPP_CONTENT}" 0 4000 LICENSE_CONTENT)
endif()
file(WRITE "${CURRENT_PACKAGES_DIR}/share/${PORT}/copyright" "${LICENSE_CONTENT}")
unset(ADDRESS_CPP_CONTENT)
unset(LICENSE_CONTENT)
