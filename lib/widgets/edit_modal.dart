import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class EditModal extends StatefulWidget {
  final Map<String, dynamic> item;
  final VoidCallback onUpdate;

  const EditModal({super.key, required this.item, required this.onUpdate});

  @override
  State<EditModal> createState() => _EditModalState();
}

class _EditModalState extends State<EditModal> {
  late TextEditingController nameController;
  late TextEditingController priceController;
  late TextEditingController stockController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.item['item_name']);
    priceController = TextEditingController(text: widget.item['price']);
    stockController = TextEditingController(text: widget.item['stock']);
  }

  Future<void> updateData() async {
    var url = Uri.parse("http://10.0.2.2/my_store/editdata.php");
    await http.post(url, body: {
      "id": widget.item['id'],
      "item_name": nameController.text,
      "price": priceController.text,
      "stock": stockController.text,
    });

    if (!mounted) return;
    Navigator.pop(context);
    widget.onUpdate();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data berhasil diperbarui ✅")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        "Edit Produk",
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama Produk"),
            ),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(labelText: "Harga"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: stockController,
              decoration: const InputDecoration(labelText: "Stok"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Batal"),
        ),
        ElevatedButton(
          onPressed: updateData,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: const Text("Simpan"),
        ),
      ],
    );
  }
}
