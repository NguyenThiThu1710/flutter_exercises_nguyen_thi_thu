import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsExerciseScreen extends StatefulWidget {
  const SharedPrefsExerciseScreen({super.key});

  @override
  State<SharedPrefsExerciseScreen> createState() =>
      _SharedPrefsExerciseScreenState();
}

class _SharedPrefsExerciseScreenState extends State<SharedPrefsExerciseScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _displayText = 'No data yet';

  Future<void> _saveName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', _nameController.text);
    await prefs.setString('saved_at', DateTime.now().toIso8601String());
    setState(() {
      _displayText = 'Saved!';
    });
  }

  Future<void> _showName() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('username');
    final savedAt = prefs.getString('saved_at');
    if (name == null || name.isEmpty) {
      setState(() {
        _displayText = 'No name saved yet';
      });
    } else {
      setState(() {
        _displayText = 'Name: $name\nSaved at: $savedAt';
      });
    }
  }

  Future<void> _clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    await prefs.remove('saved_at');
    setState(() {
      _displayText = 'Data cleared';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 3: Shared Preferences')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Enter your name',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: _saveName, child: const Text('Save')),
                ElevatedButton(onPressed: _showName, child: const Text('Show')),
                ElevatedButton(onPressed: _clear, child: const Text('Clear')),
              ],
            ),
            const SizedBox(height: 24),
            Text(_displayText),
          ],
        ),
      ),
    );
  }
}
