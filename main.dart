import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// Import file lokal Anda
import 'services/firebase_service.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const FitTrekApp());
}

class FitTrekApp extends StatelessWidget {
  const FitTrekApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<FirebaseService>(create: (_) => FirebaseService()),
        // Menambahkan StreamProvider untuk memantau status Login/Logout
        StreamProvider(
          create: (context) => context.read<FirebaseService>().user,
          initialData: null,
        ),
      ],
      child: MaterialApp(
        title: 'FitTrek',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.lime,
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          textTheme: GoogleFonts.urbanistTextTheme(Theme.of(context).textTheme),
        ),
        // Menggunakan AuthWrapper untuk menentukan halaman mana yang muncul
        home: const AuthWrapper(),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengecek apakah ada user yang sedang login atau tidak
    final user = context.watch<dynamic>(); // User dari Firebase

    if (user != null) {
      return const HomeScreen();
    }
    return const LoginScreen();
  }
}