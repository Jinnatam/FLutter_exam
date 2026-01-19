import 'package:flutter/material.dart';
import '../models/workout_item.dart';

class CompletedScreen extends StatelessWidget {
  final List<WorkoutItem> items;

  const CompletedScreen({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final completedToday = items.where((item) => item.completed && item.completedDate != null && _isSameDay(item.completedDate!, today)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Completed Today'),
        backgroundColor: Colors.orange,
      ),
      body: completedToday.isEmpty
        ? const Center(child: Text('No workouts completed today.'))
        : ListView.builder(
            itemCount: completedToday.length,
            itemBuilder: (context, index) {
              final item = completedToday[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: const Icon(Icons.check, color: Colors.white),
                ),
                title: Text(item.name),
                subtitle: Text('Sets: ${item.sets}, Weight: ${item.weight} kg'),
              );
            },
          ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}