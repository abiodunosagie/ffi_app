import 'package:flutter/material.dart';

import '../ffi/math_bindings.dart';

class DemoScreen extends StatefulWidget {
  @override
  _DemoScreenState createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {
  final TextEditingController _aController = TextEditingController(text: "5");
  final TextEditingController _bController = TextEditingController(text: "3");
  int _sumResult = 0;
  int _multiplyResult = 0;
  final bool _isWeb = MathFunctions.isWeb;

  @override
  void initState() {
    super.initState();
    _calculateResults();
  }

  void _calculateResults() {
    int a = int.tryParse(_aController.text) ?? 0;
    int b = int.tryParse(_bController.text) ?? 0;

    setState(() {
      _sumResult = MathFunctions.sum(a, b);
      _multiplyResult = MathFunctions.multiply(a, b);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('FFI Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Flutter Foreign Function Interface (FFI) Demo',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              _isWeb
                  ? 'Running on Web (using JavaScript implementation)'
                  : 'Running on Native (using C implementation)',
              style: TextStyle(
                color: _isWeb ? Colors.orange : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _aController,
                    decoration: InputDecoration(labelText: 'Value A'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _bController,
                    decoration: InputDecoration(labelText: 'Value B'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calculateResults,
              child: Text('Calculate'),
            ),
            SizedBox(height: 24),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Results:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('Sum (A + B): $_sumResult'),
                    Text('Multiply (A × B): $_multiplyResult'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            ExpansionTile(
              title: Text(
                'How FFI Works',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('1. Define C functions in native code'),
                      Text('2. Create FFI bindings in Dart'),
                      Text('3. Map C types to Dart types'),
                      Text('4. Call C functions from Dart'),
                      SizedBox(height: 8),
                      Text(
                        'Benefits:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text('• Performance critical code in C/C++'),
                      Text('• Integration with existing native libraries'),
                      Text('• Direct memory access when needed'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }
}
