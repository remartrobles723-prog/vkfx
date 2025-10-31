cmake_minimum_required(VERSION 3.10)
project(vkBasalt LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(X11 REQUIRED)

add_subdirectory(SPIRV-Headers)

add_subdirectory(src)
