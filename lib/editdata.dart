import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Editdata extends StatefulWidget {
  final List list;
  final int index;

  const Editdata({super.key, required this.list, required this.index});

  @override
  State<Editdata> createState() => _EditdataState();
}

class _EditdataState extends State<Editdata> {
  late TextEditingController controllerCode;
  late TextEditingController controllerName;
  late TextEditingController controllerPrice;
  late TextEditingController controllerStock;
  late TextEditingController controllerImage;

  Future<void> editData() async {
    var url = Uri.parse("http://10.0.2.2/my_store/editdata.php");
    await http.post(url, body: {
      "id": widget.list[widget.index]['id'],
      "itemcode": controllerCode.text,
      "itemname": controllerName.text,
      "price": controllerPrice.text,
      "stock": controllerStock.text,
      "image": controllerImage.text,
    });

    if (!mounted) return;

    // 🟢 Update data di memori agar langsung berubah di UI
    widget.list[widget.index]['item_code'] = controllerCode.text;
    widget.list[widget.index]['item_name'] = controllerName.text;
    widget.list[widget.index]['price'] = controllerPrice.text;
    widget.list[widget.index]['stock'] = controllerStock.text;
    widget.list[widget.index]['image'] = controllerImage.text;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("✅ Data berhasil diperbarui"),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // 🟣 Kirim nilai balik ke halaman sebelumnya agar auto refresh
    Navigator.pop(context, true);
  }

  @override
  void initState() {
    super.initState();
    controllerCode =
        TextEditingController(text: widget.list[widget.index]['item_code']);
    controllerName =
        TextEditingController(text: widget.list[widget.index]['item_name']);
    controllerPrice =
        TextEditingController(text: widget.list[widget.index]['price']);
    controllerStock =
        TextEditingController(text: widget.list[widget.index]['stock']);
    controllerImage =
        TextEditingController(text: widget.list[widget.index]['image']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F7),
      appBar: AppBar(
        title: const Text(
          "Edit Produk",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.3,
        surfaceTintColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  buildField("Item Code", controllerCode),
                  buildField("Item Name", controllerName),
                  buildField("Price", controllerPrice,
                      keyboard: TextInputType.number),
                  buildField("Stock", controllerStock,
                      keyboard: TextInputType.number),
                  buildField("Image URL", controllerImage),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: editData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 79, 68, 172),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  "Simpan Perubahan",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey[700],
              ),
              child: const Text("Batal"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildField(String label, TextEditingController controller,
      {TextInputType keyboard = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            color: Colors.black54,
            fontSize: 15,
          ),
          filled: true,
          fillColor: const Color(0xFFF9F9FB),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFE5E5EA)),
            borderRadius: BorderRadius.circular(14),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
                color: Color.fromARGB(255, 74, 51, 149), width: 1.4),
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
