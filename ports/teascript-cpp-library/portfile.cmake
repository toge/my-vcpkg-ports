set(VCPKG_BUILD_TYPE release) # header only library

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO Florian-Thake/TeaScript-Cpp-Library
    REF v${VERSION}
    SHA512 e2e6a96b90ea701162d1d8248c1f843a849a3b037ac9c16f13f746eadfc3cb5a2c284d21f0c46650e8ce13c7647a12cdeacd96fded2725f32169e386662d0dff
    HEAD_REF main
    PATCHES
        devendoring.patch
)

file(REMOVE_RECURSE "${SOURCE_PATH}/include/teascript/thirdparty")

file(COPY ${SOURCE_PATH}/include/teascript DESTINATION "${CURRENT_PACKAGES_DIR}/include")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include" "${CURRENT_PACKAGES_DIR}/debug/share")

vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.TXT")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
