import 'package:flutter/material.dart';
import '../config/supabase.dart';
import '../utils/helpers.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  bool loading = false;

  Future<void> register() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty || confirmController.text.isEmpty) {
      AppHelpers.showMessage(context, 'Semua kolom harus diisi');
      return;
    }

    if (password.length < 6) {
      AppHelpers.showMessage(context, 'Password minimal 6 karakter');
      return;
    }

    if (password != confirmController.text) {
      AppHelpers.showMessage(context, 'Password tidak sama');
      return;
    }

    setState(() => loading = true);

    try {
      await SupabaseConfig.client.auth.signUp(email: email, password: password);

      if (!mounted) return;

      AppHelpers.showMessage(
        context,
        'Registrasi berhasil. Silakan periksa email jika konfirmasi diaktifkan.',
      );

      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        AppHelpers.showMessage(context, 'Registrasi gagal: $e');
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrasi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const Icon(
              Icons.person_add_alt_1,
              size: 75,
              color: Color(0xFF087F8C),
            ),
            const SizedBox(height: 25),
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: confirmController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Konfirmasi Password',
                prefixIcon: Icon(Icons.lock_outline),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading ? null : register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF087F8C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                child: loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('DAFTAR'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
