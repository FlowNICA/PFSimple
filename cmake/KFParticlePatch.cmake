# Keep the external KFParticle build compatible with modern CMake and PFSimple.
file(READ "${SOURCE_DIR}/CMakeLists.txt" KFPARTICLE_CMAKE)
string(REGEX REPLACE
       "set\\(CMAKE_CXX_FLAGS_RELEASE [^\n]*\\)"
       "set(CMAKE_CXX_FLAGS_RELEASE \"\${CMAKE_CXX_FLAGS_RELEASE}\")"
       KFPARTICLE_CMAKE "${KFPARTICLE_CMAKE}")
file(WRITE "${SOURCE_DIR}/CMakeLists.txt" "${KFPARTICLE_CMAKE}")
