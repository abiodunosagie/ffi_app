cmake_minimum_required(VERSION 3.4.1)
project(math_lib)

# Include header files
include_directories(include)

# Define the library
add_library(
        math_lib
        SHARED
        src/math_function.c
)
