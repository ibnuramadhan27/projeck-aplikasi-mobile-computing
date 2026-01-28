import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../services/api.dart';
import '../services/session.dart';
import 'watchlist_form_page.dart';

class TabWatchlist extends StatefulWidget {
  const TabWatchlist({super.key});

  @override
  State<TabWatchlist> createState() => _TabWatchlistState();
}

class _TabWatchlistState extends State<TabWatchlist> {
  List<dynamic> data = [];
  bool loading = true;
  int? userId;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    userId = await Session.userId();
    await fetch();
  }

  Future<void> fetch() async {
    setState(() => loading = true);
    try {
      final uid = userId ?? await Session.userId();
      if (uid == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Session habis, silakan login ulang")),
          );
          Navigator.pushNamedAndRemoveUntil(context, "/login", (_) => false);
        }
        return;
      }

      final res = await Api.dio.get(
        "/watchlist/list.php",
        queryParameters: {"user_id": uid},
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
          const SnackBar(content: Text("Gagal mengambil watchlist")),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> deleteItem(int id) async {
    try {
      final res = await Api.dio.post(
        "/watchlist/delete.php",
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
        const SnackBar(content: Text("Gagal menghapus watchlist")),
      );
    }
  }

  void confirmDelete(int id, String title) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: Text("Hapus dari watchlist: $title ?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);
              deleteItem(id);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  Color badgeColor(String status) {
    switch (status) {
      case "Watching":
        return Colors.orange;
      case "Completed":
        return Colors.green;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Watchlist Saya"),
        actions: [
          IconButton(onPressed: fetch, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: fetch,
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : data.isEmpty
            ? const Center(child: Text("Watchlist kosong"))
            : ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, i) {
            final item = data[i] as Map<String, dynamic>;
            final id = int.parse(item["id"].toString());
            final title = (item["title"] ?? "").toString();
            final img = (item["image_url"] ?? "").toString();
            final status = (item["status"] ?? "Plan").toString();
            final progress =
                int.tryParse(item["progress_episode"].toString()) ?? 0;
            final note = (item["note"] ?? "").toString();

            return Card(
              margin: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: img.isEmpty
                          ? Image.asset("assets/images/logo.jpg",
                          width: 70, height: 90, fit: BoxFit.cover)
                          : Image.network(
                        img,
                        width: 70,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Image.asset(
                          "assets/images/logo.jpg",
                          width: 70,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: badgeColor(status),
                                  borderRadius:
                                  BorderRadius.circular(20),
                                ),
                                child: Text(
                                  status,
                                  style: const TextStyle(
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text("Progress: $progress episode"),
                          if (note.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              "Catatan: $note",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              ElevatedButton.icon(
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => WatchlistFormPage(
                                        mode: WatchlistFormMode.edit,
                                        item: item,
                                      ),
                                    ),
                                  );
                                  fetch();
                                },
                                icon: const Icon(Icons.edit),
                                label: const Text("Update"),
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
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),

      // Create watchlist: user pilih anime dari DB
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const WatchlistFormPage(mode: WatchlistFormMode.create),
            ),
          );
          fetch();
        },
        icon: const Icon(Icons.add),
        label: const Text("Tambah"),
      ),
    );
  }
}
