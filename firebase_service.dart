import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/workout_model.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- AUTHENTICATION ---
  Stream<User?> get user => _auth.authStateChanges();

  Future<UserCredential?> register(String email, String password) async {
    return await _auth.createUserWithEmailAndPassword(email: email, password: password);
  }

  Future<UserCredential?> login(String email, String password) async {
    return await _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future logout() async => await _auth.signOut();

  // --- CRUD FIRESTORE ---
  String get uid => _auth.currentUser!.uid;

  // CREATE
  Future addWorkout(Workout workout) async {
    return await _db.collection('users').doc(uid).collection('workouts').add(workout.toMap());
  }

  // READ (Real-time Stream)
  Stream<List<Workout>> getWorkouts() {
    return _db.collection('users').doc(uid).collection('workouts')
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Workout.fromMap(doc.id, doc.data()))
            .toList());
  }

  // UPDATE
  Future updateWorkout(Workout workout) async {
    return await _db.collection('users').doc(uid).collection('workouts')
        .doc(workout.id).update(workout.toMap());
  }

  // DELETE
  Future deleteWorkout(String id) async {
    return await _db.collection('users').doc(uid).collection('workouts').doc(id).delete();
  }
}