import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import 'admin_screen.dart';
import 'petugas_screen.dart';
import 'peminjam_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final service = SupabaseService();
  String error = '';

  void login() async {
    try {
      final user = await service.login(emailController.text);

      if (user == null) return;

      final role = user['role'];

      if (role == 'admin') {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const AdminScreen()));
      } else if (role == 'petugas') {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const PetugasScreen()));
      } else {
        Navigator.push(context,
            MaterialPageRoute(builder: (_) => const PeminjamScreen()));
      }
    } catch (e) {
      setState(() {
        error = 'Email tidak ditemukan';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: login,
              child: const Text('Login'),
            ),
            Text(error, style: const TextStyle(color: Colors.red))
          ],
        ),
      ),
    );
  }
}
