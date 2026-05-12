import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/workout_model.dart';
import '../services/firebase_service.dart';

class FormScreen extends StatefulWidget {
  final Workout? workout;
  const FormScreen({super.key, this.workout});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _durationController;
  String _selectedType = "Lari";

  @override
  void initState() {
    _titleController = TextEditingController(text: widget.workout?.title ?? '');
    _durationController = TextEditingController(text: widget.workout?.duration.toString() ?? '');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.workout == null ? "Tambah Olahraga" : "Edit Olahraga")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Nama Aktivitas"),
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              TextFormField(
                controller: _durationController,
                decoration: const InputDecoration(labelText: "Durasi (Menit)"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              DropdownButtonFormField(
                initialValue: _selectedType,
                items: ["Lari", "Sepeda", "Gym"].map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                onChanged: (val) => setState(() => _selectedType = val.toString()),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.lime, minimumSize: const Size(double.infinity, 50)),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final newWorkout = Workout(
                      id: widget.workout?.id ?? '',
                      title: _titleController.text,
                      type: _selectedType,
                      duration: int.parse(_durationController.text),
                      calories: int.parse(_durationController.text) * 7, // Simulasi hitung kalori
                      date: DateTime.now(),
                    );

                    if (widget.workout == null) {
                      context.read<FirebaseService>().addWorkout(newWorkout);
                    } else {
                      context.read<FirebaseService>().updateWorkout(newWorkout);
                    }
                    Navigator.pop(context);
                  }
                },
                child: const Text("SIMPAN DATA", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }
}