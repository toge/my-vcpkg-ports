vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO sparsehash/sparsehash
    REF sparsehash-2.0.4
    SHA512 40C007BC5814DD5F2BDACD5EC884BC5424F7126F182D4C7B34371F88B674456FC193B947FDD283DBD0C7EB044D8F06BAF8CAEC6C93E73B1B587282B9026EA877
    HEAD_REF master
    PATCHES
        fix-cpp20.patch
)

if(VCPKG_TARGET_IS_WINDOWS)

	file(COPY ${SOURCE_PATH}/src/google DESTINATION ${CURRENT_PACKAGES_DIR}/include)
	file(COPY ${SOURCE_PATH}/src/sparsehash DESTINATION ${CURRENT_PACKAGES_DIR}/include)
	file(COPY ${SOURCE_PATH}/src/windows/sparsehash/internal/sparseconfig.h DESTINATION ${CURRENT_PACKAGES_DIR}/include/sparsehash/internal)

else()

	vcpkg_configure_make(
		SOURCE_PATH "${SOURCE_PATH}"
		AUTOCONFIG
	)

	vcpkg_install_make()

endif()

configure_file(
    ${CMAKE_CURRENT_LIST_DIR}/Config.cmake.in 
    ${CURRENT_PACKAGES_DIR}/share/sparsehash/sparsehash-config.cmake 
    @ONLY
)

configure_file(${SOURCE_PATH}/COPYING ${CURRENT_PACKAGES_DIR}/share/sparsehash/copyright COPYONLY)
file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

vcpkg_fixup_pkgconfig()
