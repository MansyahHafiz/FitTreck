import 'package:flutter/material.dart';
import '../models/workout_model.dart';
import 'form_screen.dart';

class DetailScreen extends StatelessWidget {
  final Workout workout;
  const DetailScreen({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(workout.title),
              background: Container(color: Colors.lime),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Hero(
                tag: workout.id,
                child: Column(
                  children: [
                    _buildStatTile("Tipe", workout.type, Icons.category),
                    _buildStatTile("Durasi", "${workout.duration} Menit", Icons.timer),
                    _buildStatTile("Kalori", "${workout.calories} kkal", Icons.local_fire_department),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.edit),
                      label: const Text("EDIT DATA"),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => FormScreen(workout: workout))),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatTile(String label, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: Colors.lime),
      title: Text(label),
      trailing: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
    );
  }
}