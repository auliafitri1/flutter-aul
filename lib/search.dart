import 'package:auliaa/16.dart';
import 'package:flutter/material.dart';
import 'menu.dart';
import 'item_widget.dart'; // pastikan ada import ItemWidget
import 'data.dart';       // pastikan allData diimport dari sini

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).unfocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        backgroundColor: const Color.fromARGB(255, 248, 248, 248),
      ),
      drawer: DrawerAul(
        ItemPilihan: (index) {
          Navigator.pop(context);
        },
      ),

      body: Column(
        children: [
          // 🔎 Search Bar
          Padding(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari sesuatu...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
          ),

          // 🔥 Banner Promo
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 167, 165, 165),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                // Bagian teks
    Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "DISKON KEMERDEKAAN",
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        "35%",
        style: TextStyle(
          fontSize: 40,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 12),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 238, 238, 238),
          foregroundColor: const Color.fromARGB(255, 218, 85, 85),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => GradientAul()),
          );
        },
        child: const Text("Belanja Sekarang"),
      ),
    ],
  ),
),


                // Bagian gambar
                Align(
                  alignment: Alignment.centerRight,
                  child: Image.asset(
                    "assets/i.png",
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 📦 Produk
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                crossAxisCount: 2,
                childAspectRatio: 0.6,
              ),
              itemCount: allData.length,
              itemBuilder: (context, index) {
                return ItemWidget(product: allData[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
