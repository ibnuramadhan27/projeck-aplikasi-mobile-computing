import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../services/api.dart';

enum AnimeFormMode { create, edit }

class AnimeFormPage extends StatefulWidget {
  final AnimeFormMode mode;
  final Map<String, dynamic>? anime;

  const AnimeFormPage({super.key, required this.mode, this.anime});

  @override
  State<AnimeFormPage> createState() => _AnimeFormPageState();
}

class _AnimeFormPageState extends State<AnimeFormPage> {
  final _formKey = GlobalKey<FormState>();

  final titleC = TextEditingController();
  final synopsisC = TextEditingController();
  final imageC = TextEditingController();
  final genreC = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.mode == AnimeFormMode.edit && widget.anime != null) {
      titleC.text = (widget.anime!["title"] ?? "").toString();
      synopsisC.text = (widget.anime!["synopsis"] ?? "").toString();
      imageC.text = (widget.anime!["image_url"] ?? "").toString();
      genreC.text = (widget.anime!["genre"] ?? "").toString();
    }
  }

  @override
  void dispose() {
    titleC.dispose();
    synopsisC.dispose();
    imageC.dispose();
    genreC.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (loading) return;
    setState(() => loading = true);

    final isEdit = widget.mode == AnimeFormMode.edit;
    final endpoint = isEdit ? "/anime/update.php" : "/anime/create.php";

    final data = {
      if (isEdit) "id": widget.anime!["id"].toString(),
      "title": titleC.text.trim(),
      "synopsis": synopsisC.text.trim(),
      "image_url": imageC.text.trim(),
      "genre": genreC.text.trim(),
    };

    try {
      final res = await Api.dio.post(
        endpoint,
        data: data,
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
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal menyimpan data anime")),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleBar =
    widget.mode == AnimeFormMode.create ? "Tambah Anime" : "Edit Anime";

    return Scaffold(
      appBar: AppBar(title: Text(titleBar)),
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
                TextFormField(
                  controller: titleC,
                  decoration: const InputDecoration(
                    labelText: "Title",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                  (v == null || v.trim().isEmpty) ? "Wajib diisi" : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: genreC,
                  decoration: const InputDecoration(
                    labelText: "Genre (misal: Action, Romance)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: imageC,
                  decoration: const InputDecoration(
                    labelText: "Image URL (optional)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: synopsisC,
                  minLines: 4,
                  maxLines: null,
                  decoration: const InputDecoration(
                    labelText: "Synopsis",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: loading
                        ? null
                        : () {
                      if (_formKey.currentState!.validate()) {
                        submit();
                      }
                    },
                    child: Text(loading ? "Menyimpan..." : "Simpan"),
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
