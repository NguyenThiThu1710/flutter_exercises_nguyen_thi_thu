import 'package:flutter/material.dart';
import 'screens/list_view_exercise.dart';
import 'screens/grid_view_exercise.dart';
import 'screens/shared_prefs_exercise.dart';
import 'screens/async_exercise.dart';
import 'screens/isolate_factorial_screen.dart';

void main() {
  runApp(const LabApp());
}

class LabApp extends StatelessWidget {
  const LabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab Exercises',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': 'Bài 1: ListView Contacts',
        'subtitle': 'Scrollable list với avatar',
        'screen': const ListViewExerciseScreen(),
      },
      {
        'title': 'Bài 2: GridView Gallery',
        'subtitle': 'GridView.count & GridView.extent',
        'screen': const GridViewExerciseScreen(),
      },
      {
        'title': 'Bài 3: Shared Preferences',
        'subtitle': 'Save / Show / Clear name',
        'screen': const SharedPrefsExerciseScreen(),
      },
      {
        'title': 'Bài 4: Async Programming',
        'subtitle': 'Loading user 3 giây',
        'screen': const AsyncExerciseScreen(),
      },
      {
        'title': 'Bài 5: Isolate Factorial',
        'subtitle': 'Tính 30000! bằng isolate',
        'screen': const IsolateFactorialScreen(),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab – Multiple Exercises'),
      ),
      body: ListView.separated(
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = items[index];
          return ListTile(
            title: Text(item['title'] as String),
            subtitle: Text(item['subtitle'] as String),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => item['screen'] as Widget,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
