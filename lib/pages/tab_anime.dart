import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../services/api.dart';
import 'anime_form_page.dart';

class TabAnime extends StatefulWidget {
  const TabAnime({super.key});

  @override
  State<TabAnime> createState() => _TabAnimeState();
}

class _TabAnimeState extends State<TabAnime> {
  final searchC = TextEditingController();
  List<dynamic> data = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetch();
  }

  @override
  void dispose() {
    searchC.dispose();
    super.dispose();
  }

  Future<void> fetch() async {
    setState(() => loading = true);
    try {
      final res = await Api.dio.get(
        "/anime/list.php",
        queryParameters: {"q": searchC.text.trim()},
      );
      final parsed = res.data is String ? jsonDecode(res.data) : res.data;

      if (parsed["success"] == true) {
        setState(() => data = List<dynamic>.from(parsed["data"] ?? []));
      } else {
        setState(() => data = []);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(parsed["message"].toString())),
          );
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal mengambil data anime")),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> deleteAnime(int id) async {
    try {
      final res = await Api.dio.post(
        "/anime/delete.php",
        data: {"id": id},
        options: Options(contentType: Headers.formUrlEncodedContentType),
      );
      final parsed = res.data is String ? jsonDecode(res.data) : res.data;

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(parsed["message"].toString())),
      );
      if (parsed["success"] == true) fetch();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal menghapus anime")),
      );
    }
  }

  void confirmDelete(int id, String title) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: Text("Hapus anime: $title ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              deleteAnime(id);
            },
            child: const Text("Hapus"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Anime (Database)"),
        actions: [
          IconButton(
            onPressed: fetch,
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: Column(
        children: [
          // Search bar (TextField)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: searchC,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Cari judul anime...",
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: fetch,
                  ),
                ),
                onSubmitted: (_) => fetch(),
              ),
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: fetch,
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : data.isEmpty
                  ? const Center(child: Text("Data anime kosong"))
                  : ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, i) {
                  final item = data[i] as Map<String, dynamic>;
                  final id = int.parse(item["id"].toString());
                  final title = (item["title"] ?? "").toString();
                  final genre = (item["genre"] ?? "").toString();
                  final img = (item["image_url"] ?? "").toString().trim();
                  debugPrint("IMG dari API: $img");
                  final synopsis =
                  (item["synopsis"] ?? "").toString();

                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Image Network
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: img.isEmpty
                                ? Image.asset(
                              "assets/images/logo.jpg",
                              width: 70,
                              height: 90,
                              fit: BoxFit.cover,
                            )
                                : Image.network(
                              img,
                              width: 70,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (c, e, s) {
                                return Image.asset(
                                  "assets/images/logo.jpg",
                                  width: 70,
                                  height: 90,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text("Genre: $genre"),
                                const SizedBox(height: 6),
                                Text(
                                  synopsis,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    ElevatedButton.icon(
                                      onPressed: () async {
                                        await Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                AnimeFormPage(
                                                  mode: AnimeFormMode.edit,
                                                  anime: item,
                                                ),
                                          ),
                                        );
                                        fetch();
                                      },
                                      icon: const Icon(Icons.edit),
                                      label: const Text("Edit"),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red),
                                      onPressed: () =>
                                          confirmDelete(id, title),
                                      icon: const Icon(Icons.delete),
                                      label: const Text("Hapus"),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // Create button
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
              const AnimeFormPage(mode: AnimeFormMode.create),
            ),
          );
          fetch();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
