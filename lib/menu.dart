// ignore_for_file: avoid_print, non_constant_identifier_names, avoid_unnecessary_containers

import 'dart:convert';
import 'dart:async';
import 'package:auliaa/adddata.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'home.dart' as home;
import 'list.dart' as list;
import 'search.dart' as search;
import 'profile.dart' as profile;
import './detail.dart';
import 'adddata.dart';

//TabBar
class HalamanGabung extends StatefulWidget {
  final int halamanAwal;
  const HalamanGabung({super.key, this.halamanAwal = 0});

  @override
  State<HalamanGabung> createState() => _HalamanGabungState();
}

class _HalamanGabungState extends State<HalamanGabung>
    with SingleTickerProviderStateMixin {
  late int _halamKe;

  final List<Widget> _halaman = [
    home.Home(),
    search.Search(),
    list.List(),
    profile.Profile(),
  ];

  @override
  void initState() {
    super.initState();
    _halamKe = widget.halamanAwal;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerAul(
        ItemPilihan: (index) {
          Navigator.pop(context);
        },
      ), //Connect Sideb

      body: Builder(
        builder: (context) {
          print("Menampilkan index $_halamKe => ${_halaman[_halamKe]}");
          return _halaman[_halamKe];
        },
      ),

      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadiusGeometry.only(
          topRight: Radius.circular(24),
          topLeft: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 241, 241, 241),
          selectedItemColor: Color.fromRGBO(73, 73, 73, 1),
          unselectedItemColor: const Color.fromARGB(255, 172, 170, 170),
          currentIndex: _halamKe,
          onTap: (index) => {
            setState(() {
              _halamKe = index;
            }),
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.list), label: "List"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

//SideBar
class DrawerAul extends StatelessWidget {
  final Function(int) ItemPilihan;
  const DrawerAul({super.key, required this.ItemPilihan});

  @override
  Widget build(BuildContext context) => Drawer(
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [buildHeader(context), buildMenuItems(context)],
      ),
    ),
  );

  Widget buildHeader(BuildContext context) => Container(
    color: const Color.fromARGB(255, 204, 204, 204),
    padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
    child: Column(
      children: [
        InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HalamanGabung(halamanAwal: 3),
              ),
            );
          },
          child: CircleAvatar(
            radius: 51,
            backgroundImage: AssetImage("assets/cardigan.png"),
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Veloura Wear',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'toko elegan & feminim',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 15),
      ],
    ),
  );

  Widget buildMenuItems(BuildContext context) => Container(
    child: Wrap(
      children: [
        ListTile(
          leading: const Icon(Icons.home),
          title: const Text('Home'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HalamanGabung()),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.search),
          title: const Text('Search'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HalamanGabung(halamanAwal: 1),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.list),
          title: const Text('List'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HalamanGabung(halamanAwal: 2),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.person),
          title: const Text('Profile'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HalamanGabung(halamanAwal: 3),
              ),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.store),
          title: const Text('Store'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HalamanStore()),
            );
          },
        ),
      ],
    ),
  );
}


class HalamanStore extends StatefulWidget {
  const HalamanStore({super.key});

  @override
  State<HalamanStore> createState() => _HalamanStoreState();
}

class _HalamanStoreState extends State<HalamanStore> {
  late Future<List> _dataFuture;

  Future<List> getData() async {
    final response = await http.get(
      Uri.parse("http://10.0.2.2/my_store/getdata.php"),
    );
    return json.decode(response.body);
  }

  @override
  void initState() {
    super.initState();
    _dataFuture = getData();
  }

  // 🔹 Fungsi refresh data dari server
  void refreshData({String? message}) {
    setState(() {
      _dataFuture = getData();
    });

    if (message != null && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("My Store", style: TextStyle(color: Colors.indigo)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.indigo),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(builder: (BuildContext context) => const Adddata()),
          );
          if (result == true) refreshData(message: "✅ Produk berhasil ditambahkan");
        },
      ),
      body: FutureBuilder<List>(
        future: _dataFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(color: Colors.indigo));
          }

          return ItemList(list: snapshot.data!, onRefresh: refreshData);
        },
      ),
    );
  }
}

class ItemList extends StatelessWidget {
  final List list;
  final void Function({String? message}) onRefresh;

  const ItemList({super.key, required this.list, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final item = list[i];
        final imageUrl = item['image'] ?? '';

        return GestureDetector(
          onTap: () async {
            final result = await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (BuildContext context) => Detail(list: list, index: i),
              ),
            );

            // 🔹 Kalau dari Detail ada perubahan, refresh daftar
            if (result == true) onRefresh(message: "✅ Data diperbarui");
            if (result == "deleted") onRefresh(message: "🗑️ Produk dihapus");
          },
          child: Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.image_not_supported, size: 40),
                      )
                    : const Icon(Icons.image, size: 40, color: Colors.grey),
              ),
              title: Text(
                item['item_name'] ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                "Stok : ${item['stock'] ?? '-'}",
                style: const TextStyle(color: Colors.indigo),
              ),
              trailing: Text(
                "Rp ${item['price'] ?? '-'}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class HalAul extends StatelessWidget {
  const HalAul({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profil")),
      body: const Center(),
    );
  }
}
