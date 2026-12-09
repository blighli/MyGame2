cmake_minimum_required(VERSION 4.4)

project(MyGame2)

set(CMAKE_CXX_STANDARD 11)

# 为 clangd 等工具生成 compile_commands.json
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

include_directories(include)

find_package(OpenGL)

if (APPLE)
    find_library(GLFW NAMES libglfw3.a PATHS lib/apple)
    find_library(FreeImage NAMES libfreeimage.a PATHS lib/apple)
    find_library(COCOA_FRAMEWORK Cocoa)
    find_library(IOKIT_FRAMEWORK IOKit)
    find_library(CORE_FOUNDATION_FRAMEWORK CoreFoundation)
    find_library(CORE_VIDEO_FRAMEWORK CoreVideo)
elseif(MSVC)
    find_library(GLFW NAMES glfw3dll.lib PATHS lib/msvc)
    find_library(assimp NAMES assimp-vc145-mt.lib PATHS lib/msvc)
    find_library(FreeImage NAMES FreeImage.lib PATHS lib/msvc)
elseif(MINGW)
    find_library(GLFW NAMES libglfw3.a PATHS lib/mingw)
    find_library(FreeImage NAMES libfreeimage.a PATHS lib/mingw)
endif()


list(APPEND LIBS
        "${GLFW}"
        "${FreeImage}"
        "${OPENGL_LIBRARIES}"
        "${assimp}")
if (APPLE)
    list(APPEND LIBS
            "${COCOA_FRAMEWORK}"
            "${IOKIT_FRAMEWORK}"
            "${CORE_FOUNDATION_FRAMEWORK}"
            "${CORE_VIDEO_FRAMEWORK}")
endif()

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin/")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG "${CMAKE_SOURCE_DIR}/bin/")
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE "${CMAKE_SOURCE_DIR}/bin/")

add_executable(MyGame2 src/main.cpp)
target_link_libraries(MyGame2 PRIVATE ${LIBS})
