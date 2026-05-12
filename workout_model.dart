import 'package:cloud_firestore/cloud_firestore.dart';

class Workout {
  String id;
  String title;
  String type; // Lari, Sepeda, Gym
  int duration; // menit
  int calories;
  DateTime date;

  Workout({
    required this.id,
    required this.title,
    required this.type,
    required this.duration,
    required this.calories,
    required this.date,
  });

  // Perbaikan pada Factory Method
  factory Workout.fromMap(String id, Map<String, dynamic> data) {
    return Workout(
      id: id,
      title: data['title'] ?? '',
      type: data['type'] ?? 'Lari',
      duration: (data['duration'] ?? 0) as int,
      calories: (data['calories'] ?? 0) as int,
      // Cara aman mengambil tanggal dari Firestore
      date: data['date'] != null 
          ? (data['date'] as Timestamp).toDate() 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'type': type,
      'duration': duration,
      'calories': calories,
      'date': date,
    };
  }
}