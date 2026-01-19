import 'package:flutter/material.dart';
import '../models/workout_item.dart';
import '../widgets/animated_button.dart';

// AI-ASSISTED: หน้า Form สำหรับ Add/Edit พร้อม Validation
class FormScreen extends StatefulWidget {
  final WorkoutItem? itemToEdit;

  const FormScreen({super.key, this.itemToEdit});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _setsController;
  late TextEditingController _weightController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.itemToEdit?.name ?? '');
    _setsController = TextEditingController(text: widget.itemToEdit?.sets.toString() ?? '');
    _weightController = TextEditingController(text: widget.itemToEdit?.weight.toString() ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _setsController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _saveForm() {
    // AI-ASSISTED: Validation Logic
    if (_formKey.currentState!.validate()) {
      final newItem = WorkoutItem(
        id: widget.itemToEdit?.id ?? DateTime.now().toString(),
        name: _nameController.text,
        sets: int.parse(_setsController.text),
        weight: double.parse(_weightController.text),
      );
      // ส่งข้อมูลกลับไปหน้า Home
      Navigator.pop(context, newItem);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.itemToEdit == null ? 'Add Exercise' : 'Edit Exercise'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Field 1: Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Exercise Name', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.fitness_center),
                ),
                validator: (value) => value == null || value.isEmpty ? 'Please enter exercise name' : null,
              ),
              const SizedBox(height: 15),
              
              // Field 2: Sets
              TextFormField(
                controller: _setsController,
                decoration: const InputDecoration(
                  labelText: 'Sets', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.repeat),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter sets';
                  final n = int.tryParse(value);
                  if (n == null || n <= 1) return 'Sets must be > 1';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Field 3: Weight
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(
                  labelText: 'Weight (kg)', 
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Enter weight';
                  final n = double.tryParse(value);
                  if (n == null || n <= 1) return 'Weight must be > 1';
                  return null;
                },
              ),
              const SizedBox(height: 25),
              
              // ใช้ Custom Button ที่สร้างแยกไว้
              AnimatedScaleButton(
                onPressed: _saveForm,
                child: const Text('Save Routine'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}