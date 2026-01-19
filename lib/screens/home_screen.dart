import 'package:flutter/material.dart';
import '../models/workout_item.dart';
import '../widgets/animated_button.dart';
import 'form_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HomeScreen({super.key, required this.toggleTheme, required this.isDarkMode});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ข้อมูลจำลอง (Mock Data)
  List<WorkoutItem> items = [
    WorkoutItem(id: '1', name: 'Push-ups', sets: 3, weight: 0.0),
    WorkoutItem(id: '2', name: 'Squats', sets: 4, weight: 20.0),
    WorkoutItem(id: '3', name: 'Dumbbell Press', sets: 3, weight: 15.0),
  ];

  String searchQuery = "";

  // AI-ASSISTED: Search Logic
  List<WorkoutItem> get filteredItems {
    if (searchQuery.isEmpty) return items;
    return items.where((item) => item.name.toLowerCase().contains(searchQuery.toLowerCase())).toList();
  }

  void _addItem(WorkoutItem newItem) {
    setState(() => items.add(newItem));
  }

  void _editItem(int index, WorkoutItem editedItem) {
    setState(() => items[index] = editedItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Workout Routine'),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search Exercise',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => searchQuery = val),
            ),
          ),
          
          // List Area
          Expanded(
            // AI-ASSISTED: ใช้ ReorderableListView เมื่อไม่มีการค้นหา (เพราะ Index จะเพี้ยนถ้า Search อยู่)
            child: searchQuery.isEmpty
                ? ReorderableListView(
                    onReorder: (oldIndex, newIndex) {
                      setState(() {
                        if (newIndex > oldIndex) newIndex -= 1;
                        final item = items.removeAt(oldIndex);
                        items.insert(newIndex, item);
                      });
                    },
                    children: [
                      for (int index = 0; index < items.length; index++)
                        _buildListItem(items[index], index, index)
                    ],
                  )
                : ListView.builder(
                    itemCount: filteredItems.length,
                    itemBuilder: (context, index) {
                      // หา index จริงใน list หลัก เพื่อให้แก้ถูกตัว
                      int realIndex = items.indexOf(filteredItems[index]);
                      return _buildListItem(filteredItems[index], index, realIndex);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: AnimatedScaleButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormScreen()),
          );
          if (result != null && result is WorkoutItem) {
            _addItem(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildListItem(WorkoutItem item, int displayIndex, int realIndex) {
    return Dismissible(
      key: ValueKey(item.id), 
      // AI-ASSISTED: Dismissible 2 Directions
      background: Container(
        color: Colors.blue, 
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        child: const Icon(Icons.edit, color: Colors.white),
      ),
      secondaryBackground: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.endToStart) { // ลบ
          setState(() => items.removeAt(realIndex));
          return true;
        } else if (direction == DismissDirection.startToEnd) { // แก้ไข
           final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FormScreen(itemToEdit: item)),
          );
          if (result != null && result is WorkoutItem) {
            _editItem(realIndex, result);
          }
          return false; // ไม่ลบออกจาก UI
        }
        return false;
      },
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.orangeAccent,
            child: Text((displayIndex + 1).toString(), style: const TextStyle(color: Colors.white)),
          ),
          title: Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text('Sets: ${item.sets}\nWeight: ${item.weight} kg'),
          trailing: const Icon(Icons.drag_handle),
        ),
      ),
    );
  }
}