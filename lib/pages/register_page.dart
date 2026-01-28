import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../services/api.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final usernameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    usernameC.dispose();
    emailC.dispose();
    passC.dispose();
    super.dispose();
  }

  bool isGmail(String email) {
    final e = email.trim().toLowerCase();
    return RegExp(r'^[^@]+@gmail\.com$').hasMatch(e);
  }

  Future<void> doRegister() async {
    if (loading) return;
    setState(() => loading = true);

    try {
      final res = await Api.dio.post(
        "/auth/register.php",
        data: {
          "username": usernameC.text.trim(),
          "email": emailC.text.trim(),
          "password": passC.text.trim(),
        },
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );

      final parsed = res.data is String ? jsonDecode(res.data) : res.data;

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(parsed["message"].toString())),
      );

      if (parsed["success"] == true) {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Register gagal (cek API/Internet)")),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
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
                  controller: usernameC,
                  decoration: const InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final val = (v ?? "").trim();
                    if (val.isEmpty) return "Username wajib diisi";
                    if (val.length < 3) return "Username minimal 3 karakter";
                    return null;
                  },
                ),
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
                  validator: (v) {
                    final val = (v ?? "").trim();
                    if (val.isEmpty) return "Password wajib diisi";
                    if (val.length < 4) return "Password minimal 4 karakter";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading
                        ? null
                        : () {
                      if (_formKey.currentState!.validate()) {
                        doRegister();
                      }
                    },
                    child: Text(loading ? "Loading..." : "Register"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
