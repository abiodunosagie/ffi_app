#ifndef MATH_LIB_H
#define MATH_LIB_H

#ifdef __cplusplus
extern "C" {
#endif

#include <stdint.h>

// For platform-specific export macros
#ifdef _WIN32
#define MATH_LIB_EXPORT __declspec(dllexport)
#else
#define MATH_LIB_EXPORT __attribute__((visibility("default")))
#endif

// Function declarations
MATH_LIB_EXPORT int32_t sum(int32_t a, int32_t b);
MATH_LIB_EXPORT int32_t multiply(int32_t a, int32_t b);

#ifdef __cplusplus
}
#endif

#endif // MATH_LIB_H