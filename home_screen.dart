import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import '../services/firebase_service.dart';
import '../models/workout_model.dart';
import 'form_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.read<FirebaseService>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("FitTrek Dashboard", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () => db.logout(), icon: const Icon(Icons.logout))],
      ),
      body: StreamBuilder<List<Workout>>(
        stream: db.getWorkouts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.network('https://assets10.lottiefiles.com/packages/lf20_at6m9mdf.json', height: 200),
                  const Text("Belum ada data olahraga. Ayo mulai!"),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final workout = snapshot.data![index];
              return Hero(
                tag: workout.id, // HERO ANIMATION
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  color: const Color(0xFF1E293B),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.lime,
                      child: Icon(_getIcon(workout.type), color: Colors.black),
                    ),
                    title: Text(workout.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${workout.duration} menit - ${workout.calories} kkal"),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(workout: workout))),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => db.deleteWorkout(workout.id),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.lime,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FormScreen())),
      ),
    );
  }

  IconData _getIcon(String type) {
    if (type == "Lari") return Icons.directions_run;
    if (type == "Sepeda") return Icons.directions_bike;
    return Icons.fitness_center;
  }
}