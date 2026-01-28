import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../services/api.dart';
import '../services/session.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  bool isGmail(String email) {
    final e = email.trim().toLowerCase();
    return RegExp(r'^[^@]+@gmail\.com$').hasMatch(e);
  }

  void showWelcomeBanner(String username) {
    ScaffoldMessenger.of(context).clearMaterialBanners();
    ScaffoldMessenger.of(context).showMaterialBanner(
      MaterialBanner(
        content: Text("Selamat datang, $username"),
        leading: const Icon(Icons.celebration),
        actions: [
          TextButton(
            onPressed: () => ScaffoldMessenger.of(context).clearMaterialBanners(),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Future<void> doLogin() async {
    if (loading) return;
    setState(() => loading = true);

    try {
      final res = await Api.dio.post(
        "/auth/login.php",
        data: {
          "email": emailC.text.trim(),
          "password": passC.text.trim(),
        },
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      final parsed = res.data is String ? jsonDecode(res.data) : res.data;

      if (!mounted) return;

      if (parsed["success"] == true) {
        final data = parsed["data"];
        final userId = int.parse(data["user_id"].toString());
        final email = data["email"].toString();
        final username = data["username"].toString();
        final token = data["token"].toString();

        await Session.saveLogin(
          userId: userId,
          email: email,
          username: username,
          token: token,
        );

        // message atas (banner)
        showWelcomeBanner(username);

        // lanjut ke dashboard setelah sebentar
        Future.delayed(const Duration(milliseconds: 700), () {
          if (!mounted) return;
          Navigator.pushNamedAndRemoveUntil(context, "/dashboard", (_) => false);
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(parsed["message"].toString())),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login gagal (cek API/Internet)")),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Image.asset("assets/images/logo.jpg", height: 90),
                const SizedBox(height: 12),

                TextFormField(
                  controller: emailC,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Gmail",
                    hintText: "contoh@gmail.com",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final val = (v ?? "").trim();
                    if (val.isEmpty) return "Gmail wajib diisi";
                    if (!isGmail(val)) return "Harus Gmail (@gmail.com)";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: passC,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  (v == null || v.trim().isEmpty) ? "Password wajib" : null,
                ),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading
                        ? null
                        : () {
                      if (_formKey.currentState!.validate()) doLogin();
                    },
                    child: Text(loading ? "Loading..." : "Login"),
                  ),
                ),

                TextButton(
                  onPressed: () => Navigator.pushNamed(context, "/register"),
                  child: const Text("Belum punya akun? Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
