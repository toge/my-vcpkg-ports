vcpkg_download_distfile(ARCHIVE
    URLS "https://www.agentpp.com/download/snmp++-${VERSION}.tar.gz"
    FILENAME "snmp++-${VERSION}.tar.gz"
    SHA512 d265ce0c813778396b706f55c2f01657a23953d9e8137baa7eb28e6972b0bbe3244744520d30daf8e549c5a4d9323e706ad3578c44c7be0060f57a3959784ce9
)

vcpkg_extract_source_archive(
    SOURCE_PATH
    ARCHIVE "${ARCHIVE}"
    PATCHES
        fix-cmake.patch
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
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
