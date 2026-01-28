import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/api.dart';

class TabArticles extends StatefulWidget {
  const TabArticles({super.key});

  @override
  State<TabArticles> createState() => _TabArticlesState();
}

class _TabArticlesState extends State<TabArticles> {
  List<dynamic> data = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch() async {
    setState(() => loading = true);
    try {
      final res = await Api.dio.get("/articles/list.php");
      final parsed = res.data is String ? jsonDecode(res.data) : res.data;

      if (parsed["success"] == true) {
        setState(() => data = List<dynamic>.from(parsed["data"] ?? []));
      } else {
        setState(() => data = []);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal mengambil artikel")),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  void showArticle(Map<String, dynamic> a) {
    // message: dialog
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text((a["title"] ?? "").toString()),
        content: SingleChildScrollView(
          child: Text((a["content"] ?? "").toString()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Tutup"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Artikel Anime")),
      body: RefreshIndicator(
        onRefresh: fetch,
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : data.isEmpty
            ? const Center(child: Text("Artikel kosong"))
            : ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, i) {
            final a = data[i] as Map<String, dynamic>;
            final img = (a["image_url"] ?? "").toString();

            return InkWell(
              onTap: () => showArticle(a),
              child: Card(
                margin: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (img.isNotEmpty)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            img,
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Image.asset(
                              "assets/images/logo.jpg",
                              height: 120,
                              width: double.infinity,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      Text(
                        (a["title"] ?? "").toString(),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        (a["content"] ?? "").toString(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
