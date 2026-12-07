# Cross-compiles the game for 64-bit Windows with MinGW-w64 from Homebrew
set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR x86_64)
set(CMAKE_C_COMPILER x86_64-w64-mingw32-gcc)
set(CMAKE_CXX_COMPILER x86_64-w64-mingw32-g++)
set(CMAKE_RC_COMPILER x86_64-w64-mingw32-windres)
# CMake looks for Windows headers and libraries only in the compiler's own sysroot, or in MINGW_SYSROOT when set
if(DEFINED ENV{MINGW_SYSROOT})
	set(MINGW_SYSROOT "$ENV{MINGW_SYSROOT}")
	if(NOT IS_DIRECTORY "${MINGW_SYSROOT}")
		message(FATAL_ERROR "MINGW_SYSROOT is not a folder: ${MINGW_SYSROOT}")
	endif()
else()
	execute_process(COMMAND ${CMAKE_C_COMPILER} -print-sysroot
		OUTPUT_VARIABLE MINGW_SYSROOT OUTPUT_STRIP_TRAILING_WHITESPACE ERROR_QUIET)
	if(NOT IS_DIRECTORY "${MINGW_SYSROOT}")
		message(FATAL_ERROR "No MinGW-w64 found: ${CMAKE_C_COMPILER} is not in PATH or has no sysroot. "
			"Install it with: brew install mingw-w64. Or set MINGW_SYSROOT to its toolchain-x86_64 folder.")
	endif()
endif()
set(CMAKE_FIND_ROOT_PATH "${MINGW_SYSROOT}")
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
# windres drops the quotes of defines like WINDOWS_ICON_PATH when it pipes through the preprocessor
set(CMAKE_RC_FLAGS_INIT "--use-temp-file")
# no libgcc or winpthread DLLs to ship alongside
set(CMAKE_EXE_LINKER_FLAGS_INIT "-static")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-static")
