import 'package:flutter/material.dart';

class ListViewExerciseScreen extends StatelessWidget {
  const ListViewExerciseScreen({super.key});

  final List<Map<String, String>> contacts = const [
    {'name': 'Nguyễn Thị Thu', 'phone': '0123 456 789'},
    {'name': 'Trần Thị A', 'phone': '0987 654 321'},
    {'name': 'Nguyễn Thị B', 'phone': '0909 999 999'},
    {'name': 'Hồ Văn C', 'phone': '0707 111 222'},
    {'name': 'Phạm Ngọc D', 'phone': '0912 345 678'},
    {'name': 'Lương Văn E', 'phone': '0933 222 111'},
    {'name': 'Trần Xuân F', 'phone': '0901 234 567'},
    {'name': 'Võ Thị G', 'phone': '0981 222 333'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 1: ListView Contacts'),
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(c['name']![0]),
            ),
            title: Text(c['name']!),
            subtitle: Text(c['phone']!),
          );
        },
      ),
    );
  }
}
