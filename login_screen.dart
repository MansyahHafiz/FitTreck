import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firebase_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil input dari TextField
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final authService = context.read<FirebaseService>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "FitTrek Login",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.lime),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: true, // Menyamarkan password
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 30),
            _isLoading 
              ? const CircularProgressIndicator() 
              : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lime,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    setState(() => _isLoading = true);
                    try {
                      await authService.login(
                        _emailController.text.trim(),
                        _passwordController.text.trim(),
                      );
                      // Jika berhasil, AuthWrapper di main.dart akan otomatis pindah ke HomeScreen
                    } catch (e) {
                      // Menampilkan pesan jika login gagal
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Login Gagal: ${e.toString()}")),
                      );
                    } finally {
                      setState(() => _isLoading = false);
                    }
                  },
                  child: const Text(
                    "LOGIN",
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
            TextButton(
              onPressed: () {
                // Tambahkan logika navigasi ke RegisterScreen jika ada
              },
              child: const Text("Belum punya akun? Daftar di sini"),
            ),
          ],
        ),
      ),
    );
  }
}