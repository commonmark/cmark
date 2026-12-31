# the name of the target operating system
SET(CMAKE_SYSTEM_NAME Windows)

SET(MINGW_HOST i686-w64-mingw32 CACHE STRING "MinGW tool prefix")
LIST(APPEND CMAKE_TRY_COMPILE_PLATFORM_VARIABLES MINGW_HOST)
SET(CMAKE_C_COMPILER "${MINGW_HOST}-gcc" CACHE STRING "MinGW C compiler")
SET(CMAKE_CXX_COMPILER "${MINGW_HOST}-g++" CACHE STRING "MinGW C++ compiler")
SET(CMAKE_RC_COMPILER "${MINGW_HOST}-windres" CACHE STRING "MinGW resource compiler")

# HOST may include the path to the tool prefix.
GET_FILENAME_COMPONENT(MINGW_TARGET "${MINGW_HOST}" NAME)
SET(CMAKE_FIND_ROOT_PATH "/usr/${MINGW_TARGET}/" "${CMAKE_SOURCE_DIR}/windows")

# adjust the default behaviour of the FIND_XXX() commands:
# search headers and libraries in the target environment, search
# programs in the host environment
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
