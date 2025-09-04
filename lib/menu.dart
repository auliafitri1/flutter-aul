import 'package:flutter/material.dart';
import 'home.dart' as home;
import 'list.dart' as list;
import 'search.dart' as search;
import 'profile.dart' as profile;
import 'main.dart';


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
    profile.Profile()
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
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              Scaffold.of(context).openDrawer(); // membuka drawer
            },
          ),
        ),
        title: const Text(
          'Veloura Wear',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Row(
            children: [
              const Icon(Icons.search, color: Colors.black),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CardPage()),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart, color: Colors.black),
                  ),
                  Positioned(
                    top: 0,
                    right: 3,
                    child: Container(
                      height: 20,
                      width: 20,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                      ),
                      child: const Center(
                        child: Text(
                          "2",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      body: Builder(
        builder: (context) {
          print("Menampilkan index $_halamKe => ${_halaman[_halamKe]}");
          return _halaman[_halamKe];
        },
      ),

      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadiusGeometry.only(topRight: Radius.circular(24), topLeft: Radius.circular(24)),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(255, 241, 241, 241),
          selectedItemColor:Color.fromRGBO(73, 73, 73, 1),
          unselectedItemColor: const Color.fromARGB(255, 172, 170, 170),
          currentIndex: _halamKe,
          onTap: (index) => {
            setState(() {
              _halamKe = index;
            }),
          },
          items: const[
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
      children: const [
        CircleAvatar(
          radius: 51,
          backgroundImage: AssetImage("assets/cardigan.png"),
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
              MaterialPageRoute(builder: (context) => HalamanGabung(halamanAwal: 1,)),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.list),
          title: const Text('List'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HalamanGabung(halamanAwal: 2,)),
            );
          },
        ),
        ListTile(
          leading: const Icon(Icons.person),
          title: const Text('Profile'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HalamanGabung(halamanAwal: 3,)),
            );
          },
        ),
      ],
    ),
  );
}
