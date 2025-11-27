import 'package:flutter/material.dart';

class AsyncExerciseScreen extends StatefulWidget {
  const AsyncExerciseScreen({super.key});

  @override
  State<AsyncExerciseScreen> createState() => _AsyncExerciseScreenState();
}

class _AsyncExerciseScreenState extends State<AsyncExerciseScreen> {
  String message = 'Loading user...';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      message = 'User loaded successfully!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 4: Async Programming')),
      body: Center(
        child: Text(
          message,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
