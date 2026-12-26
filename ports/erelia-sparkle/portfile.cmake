vcpkg_check_linkage(ONLY_STATIC_LIBRARY)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO EreliaStudio/Sparkle
    REF 138e560da975c591d77a3eac5c8915f9441d6498
    SHA512 5d9926ff1e4c4acbff894c5b07fb2d9856de2e9b4fe547eae6288f006a9729de17916edc1d7e65ec8782613411104d83be495380c2dfa6f98262dc1f15724795
    HEAD_REF main
)

vcpkg_check_features(OUT_FEATURE_OPTIONS SPARKLE_FEATURE_OPTIONS
    FEATURES
        graphics SPARKLE_BUILD_GRAPHICS
        test-library SPARKLE_BUILD_TEST_LIBRARY
)

vcpkg_cmake_configure(
    SOURCE_PATH "${SOURCE_PATH}"
    OPTIONS
        ${SPARKLE_FEATURE_OPTIONS}
        -DBUILD_TESTING=OFF
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
    PACKAGE_NAME sparkle
    CONFIG_PATH lib/cmake/sparkle
)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

file(INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage" DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")

vcpkg_install_copyright(
    FILE_LIST
        "${SOURCE_PATH}/LICENSE"
        "${SOURCE_PATH}/resources/fonts/LICENSE-Liberation.txt"
)
