import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../services/api.dart';
import '../services/session.dart';

enum WatchlistFormMode { create, edit }

class WatchlistFormPage extends StatefulWidget {
  final WatchlistFormMode mode;
  final Map<String, dynamic>? item; // untuk edit

  const WatchlistFormPage({super.key, required this.mode, this.item});

  @override
  State<WatchlistFormPage> createState() => _WatchlistFormPageState();
}

class _WatchlistFormPageState extends State<WatchlistFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool loading = false;

  // untuk create: pilih anime_id
  List<dynamic> animeList = [];
  int? selectedAnimeId;

  // create/edit
  String status = "Plan";
  final progressC = TextEditingController(text: "0");
  final noteC = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.mode == WatchlistFormMode.edit && widget.item != null) {
      status = (widget.item!["status"] ?? "Plan").toString();
      progressC.text = (widget.item!["progress_episode"] ?? "0").toString();
      noteC.text = (widget.item!["note"] ?? "").toString();
    } else {
      fetchAnime();
    }
  }

  @override
  void dispose() {
    progressC.dispose();
    noteC.dispose();
    super.dispose();
  }

  Future<void> fetchAnime() async {
    try {
      final res = await Api.dio.get("/anime/list.php");
      final parsed = res.data is String ? jsonDecode(res.data) : res.data;
      if (parsed["success"] == true) {
        setState(() => animeList = List<dynamic>.from(parsed["data"] ?? []));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal mengambil daftar anime")),
        );
      }
    }
  }

  Future<void> submit() async {
    if (loading) return;
    setState(() => loading = true);

    try {
      final uid = await Session.userId();
      if (uid == null) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Session habis, login ulang")),
        );
        Navigator.pushNamedAndRemoveUntil(context, "/login", (_) => false);
        return;
      }

      if (widget.mode == WatchlistFormMode.create) {
        if (selectedAnimeId == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Pilih anime dulu")),
          );
          setState(() => loading = false);
          return;
        }

        final res = await Api.dio.post(
          "/watchlist/create.php",
          data: {
            "user_id": uid,
            "anime_id": selectedAnimeId,
            "status": status,
            "progress_episode": progressC.text.trim(),
            "note": noteC.text.trim(),
          },
          options: Options(contentType: Headers.formUrlEncodedContentType),
        );

        final parsed = res.data is String ? jsonDecode(res.data) : res.data;
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(parsed["message"].toString())),
        );
        if (parsed["success"] == true) Navigator.pop(context);
      } else {
        // edit update
        final res = await Api.dio.post(
          "/watchlist/update.php",
          data: {
            "id": widget.item!["id"].toString(),
            "status": status,
            "progress_episode": progressC.text.trim(),
            "note": noteC.text.trim(),
          },
          options: Options(contentType: Headers.formUrlEncodedContentType),
        );

        final parsed = res.data is String ? jsonDecode(res.data) : res.data;
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(parsed["message"].toString())),
        );
        if (parsed["success"] == true) Navigator.pop(context);
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal menyimpan watchlist")),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isCreate = widget.mode == WatchlistFormMode.create;
    return Scaffold(
      appBar: AppBar(
        title: Text(isCreate ? "Tambah Watchlist" : "Update Watchlist"),
      ),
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
                if (isCreate) ...[
                  DropdownButtonFormField<int>(
                    value: selectedAnimeId,
                    decoration: const InputDecoration(
                      labelText: "Pilih Anime",
                      border: OutlineInputBorder(),
                    ),
                    items: animeList.map((a) {
                      final m = a as Map<String, dynamic>;
                      final id = int.parse(m["id"].toString());
                      return DropdownMenuItem(
                        value: id,
                        child: Text(m["title"].toString()),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => selectedAnimeId = v),
                    validator: (v) => v == null ? "Wajib pilih anime" : null,
                  ),
                  const SizedBox(height: 12),
                ],

                DropdownButtonFormField<String>(
                  value: status,
                  decoration: const InputDecoration(
                    labelText: "Status",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: "Plan", child: Text("Plan")),
                    DropdownMenuItem(value: "Watching", child: Text("Watching")),
                    DropdownMenuItem(value: "Completed", child: Text("Completed")),
                  ],
                  onChanged: (v) => setState(() => status = v ?? "Plan"),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: progressC,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Progress Episode",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final n = int.tryParse((v ?? "").trim());
                    if (n == null || n < 0) return "Masukkan angka >= 0";
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: noteC,
                  minLines: 3,
                  maxLines: null,
                  decoration: const InputDecoration(
                    labelText: "Catatan (optional)",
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
                      if (_formKey.currentState!.validate()) submit();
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
