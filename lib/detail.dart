import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'editdata.dart';

class Detail extends StatefulWidget {
  final List list;
  final int index;

  const Detail({super.key, required this.index, required this.list});

  @override
  State<Detail> createState() => DetailState();
}

class DetailState extends State<Detail> {
  late Map<String, dynamic> item;

  @override
  void initState() {
    super.initState();
    item = Map<String, dynamic>.from(widget.list[widget.index]);
  }

  /// 🔹 Fungsi hapus data
  Future<void> deleteData() async {
    var url = Uri.parse("http://10.0.2.2/my_store/deleteData.php");
    final response = await http.post(url, body: {'id': item['id'].toString()});

    if (!mounted) return;

    if (response.statusCode == 200) {
      // sukses hapus
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Produk berhasil dihapus")),
      );
      Navigator.pop(context, "deleted"); // kirim sinyal ke halaman sebelumnya
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Gagal menghapus produk")),
      );
    }
  }

  /// 🔹 Fungsi refresh data (setelah edit)
  Future<void> refreshData() async {
    try {
      var url = Uri.parse("http://10.0.2.2/my_store/getdata.php");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final updated = data.firstWhere(
          (e) => e['id'].toString() == item['id'].toString(),
          orElse: () => null,
        );
        if (updated != null) {
          setState(() {
            item = Map<String, dynamic>.from(updated);
            widget.list[widget.index] = item;
          });
        }
      }
    } catch (e) {
      debugPrint('Error refresh data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.indigo),
        title: Text(
          item['item_name'] ?? 'Detail Produk',
          style: const TextStyle(color: Colors.indigo),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Image.network(
                (item['image'] ?? '').toString(),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.image_not_supported,
                  size: 100,
                  color: Colors.grey,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['item_name'] ?? '',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Kode Produk: ${item['item_code'] ?? '-'}",
                    style: const TextStyle(color: Colors.indigo),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Rp ${item['price'] ?? '-'}",
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Stok tersedia: ${item['stock'] ?? '-'}",
                    style: const TextStyle(fontSize: 16, color: Colors.indigo),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final result = await Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    Editdata(list: widget.list, index: widget.index),
                              ),
                            );

                            if (result == true) {
                              await refreshData();
                              Navigator.pop(context, true); // kirim sinyal update
                            }
                          },
                          icon: const Icon(Icons.edit, color: Colors.indigo),
                          label: const Text("Edit"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.indigo,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 3,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            final shouldDelete = await showDialog<bool>(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: const Text("Hapus Produk"),
                                content: Text(
                                    "Yakin ingin menghapus '${item['item_name']}'?"),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text("Batal"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(255, 76, 76, 174),
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text("Hapus"),
                                  ),
                                ],
                              ),
                            );

                            if (shouldDelete == true) {
                              await deleteData();
                            }
                          },
                          icon: const Icon(Icons.delete, color: Colors.indigo),
                          label: const Text("Delete"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.indigo,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, -2)),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Produk ditambahkan ke keranjang 🛒")),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
          ),
          child: const Text(
            "Tambah ke Keranjang",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
