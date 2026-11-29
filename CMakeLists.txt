cmake_minimum_required(VERSION 4.5)

project(MyGame2)

set(CMAKE_CXX_STANDARD 11)

include_directories(include)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin/$<CONFIG>/..")

add_executable(MyGame2 src/main.cpp)
