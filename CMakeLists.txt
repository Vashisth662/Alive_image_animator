cmake_minimum_required(VERSION 3.16)
project(AliveImageAnimator LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# ── Source files ─────────────────────────────────────────────────────────────
set(SOURCES
    src/main.cpp
    src/MainWindow.cpp
    src/ImageLoader.cpp
    src/CameraAnimator.cpp
    src/BlinkAnimator.cpp
    src/BreathingAnimator.cpp
    src/HairAnimator.cpp
    src/ParticleSystem.cpp
    src/LightingEffects.cpp
    src/VideoExporter.cpp
    src/Win32Utils.cpp
)

# ── Executable ────────────────────────────────────────────────────────────────
add_executable(AliveImageAnimator WIN32 ${SOURCES})

# MinGW: hide the console window (WIN32 above does this for MSVC;
# MinGW also needs the explicit -mwindows linker flag)
if (MINGW)
    target_link_options(AliveImageAnimator PRIVATE -mwindows)
endif()

# ── Include paths ─────────────────────────────────────────────────────────────
target_include_directories(AliveImageAnimator PRIVATE
    ${CMAKE_SOURCE_DIR}/include
    ${CMAKE_SOURCE_DIR}/deps/raylib/include
)

# ── Link raylib + Windows system libraries ────────────────────────────────────
target_link_libraries(AliveImageAnimator PRIVATE
    ${CMAKE_SOURCE_DIR}/deps/raylib/lib/libraylib.a
    opengl32
    gdi32
    winmm
    kernel32
    user32
    shell32
    comdlg32
    shlwapi
    windowscodecs
    ole32
    uuid
)

# ── Compiler flags ────────────────────────────────────────────────────────────
target_compile_options(AliveImageAnimator PRIVATE
    -O2
    -Wall
    -Wno-missing-braces
)
