import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

int factorialLength(int n) {
  BigInt result = BigInt.one;
  for (int i = 1; i <= n; i++) {
    result *= BigInt.from(i);
  }
  return result.toString().length;
}

class IsolateFactorialScreen extends StatefulWidget {
  const IsolateFactorialScreen({super.key});

  @override
  State<IsolateFactorialScreen> createState() => _IsolateFactorialScreenState();
}

class _IsolateFactorialScreenState extends State<IsolateFactorialScreen> {
  final TextEditingController _controller =
      TextEditingController(text: '30000');

  bool _isLoading = false;
  String _resultText = 'Enter n and press Calculate';
  String? _errorText;

  Future<void> _startCalculation() async {
    final text = _controller.text.trim();

    if (text.isEmpty) {
      setState(() {
        _errorText = 'Please enter a number';
        _resultText = 'Enter n and press Calculate';
      });
      return;
    }

    final n = int.tryParse(text);
    if (n == null || n <= 0) {
      setState(() {
        _errorText = 'Invalid number';
        _resultText = 'Enter n and press Calculate';
      });
      return;
    }

    if (n > 30000) {
      setState(() {
        _errorText = 'Max n = 30000';
        _resultText = 'Enter n and press Calculate';
      });
      return;
    }

    setState(() {
      _errorText = null;
      _isLoading = true;
      _resultText = 'Calculating $n!...';
    });

    final length = await compute(factorialLength, n);

    setState(() {
      _isLoading = false;
      _resultText = '$n! has $length digits';
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 5: Isolate Factorial')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter n',
                hintText: 'e.g. 1000, 5000, 30000',
                errorText: _errorText,
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _startCalculation,
              child: const Text('Calculate factorial'),
            ),
            const SizedBox(height: 24),
            if (_isLoading) ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              const Text('Calculating...'),
            ],
            if (!_isLoading) Text(_resultText, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
