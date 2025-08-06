import 'package:flutter/foundation.dart' show kIsWeb;

// Import the appropriate implementation based on platform
import 'math_web.dart' if (dart.library.io) 'math_native.dart';

// Simple wrapper class to make sure the interface is consistent
class MathFunctions {
  // Check if we're running on web
  static bool get isWeb => kIsWeb;

  // Simple addition function
  static int sum(int a, int b) {
    return nativeSum(a, b);
  }

  // Simple multiplication function
  static int multiply(int a, int b) {
    return nativeMultiply(a, b);
  }
}
