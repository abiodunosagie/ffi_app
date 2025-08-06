import 'dart:ffi';
import 'dart:io';

// Load the dynamic library
DynamicLibrary _loadLibrary() {
  if (Platform.isAndroid) {
    return DynamicLibrary.open('libmath_lib.so');
  } else if (Platform.isIOS) {
    return DynamicLibrary.process();
  } else if (Platform.isWindows) {
    return DynamicLibrary.open('math_lib.dll');
  } else if (Platform.isMacOS) {
    return DynamicLibrary.open('libmath_lib.dylib');
  } else if (Platform.isLinux) {
    return DynamicLibrary.open('libmath_lib.so');
  } else {
    throw UnsupportedError('Unsupported platform');
  }
}

// Define the function signatures as they appear in C
typedef SumFunc = Int32 Function(Int32 a, Int32 b);
typedef MultiplyFunc = Int32 Function(Int32 a, Int32 b);

// Define the Dart function signatures
typedef SumDart = int Function(int a, int b);
typedef MultiplyDart = int Function(int a, int b);

// The actual implementation (will only be compiled on native platforms)
// We use try-catch to handle the case where the library isn't loaded
int nativeSum(int a, int b) {
  try {
    final DynamicLibrary mathLib = _loadLibrary();
    final SumDart sumFunction = mathLib
        .lookup<NativeFunction<SumFunc>>('sum')
        .asFunction<SumDart>();
    return sumFunction(a, b);
  } catch (e) {
    // Fallback if the library isn't available
    return a + b;
  }
}

int nativeMultiply(int a, int b) {
  try {
    final DynamicLibrary mathLib = _loadLibrary();
    final MultiplyDart multiplyFunction = mathLib
        .lookup<NativeFunction<MultiplyFunc>>('multiply')
        .asFunction<MultiplyDart>();
    return multiplyFunction(a, b);
  } catch (e) {
    // Fallback if the library isn't available
    return a * b;
  }
}
