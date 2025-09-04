// import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(
//     home: HalHallo(),
//   )); // MaterialApp
// }

// class HalHallo extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:
//         new Center(
//           child: Text("Hallo world "),
//         ) // Center
//     ); // Scaffold
//   }
// }



// import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(
//     title: "idrcorner Application",
//     home: HalamanSatu(),
//     debugShowCheckedModeBanner: false,
//   ));
// }


import 'package:auliaa/data.dart';

import 'package:flutter/material.dart';
import 'dart:async';
import 'menu.dart';


void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HalamanSatu(),
    ),
  );
}

class HalamanSatu extends StatefulWidget {
  const HalamanSatu({super.key});

  @override
  State<HalamanSatu> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<HalamanSatu> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 6), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HalamanDua()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Image.asset('assets/keranjang.png', width: 300,),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
    // List ikon, warna, dan halaman tujuan
    final List<Map<String, dynamic>> items = [
      {
        'icon': Icons.home,
        'color': Colors.blue,
        'page': const HomeContent(),
      },
      {
        'icon': Icons.star,
        'color': Colors.blue,
        'page': const HalamanEmpat(),
      },
      {
        'icon': Icons.settings,
        'color': Colors.blue,
        'page': null, // belum ada halaman
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Baris pertama Home & Star
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildIcon(context, items[0]),
                const SizedBox(width: 40),
                _buildIcon(context, items[1]),
              ],
            ),
            const SizedBox(height: 40),
            // Baris kedua Settings di tengah
            _buildIcon(context, items[2]),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context, Map<String, dynamic> item) {
    return InkWell(
      onTap: () {
        final page = item['page'];
        if (page != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Belum ada halaman untuk ikon ini')),
          );
        }
      },
      child: Container(
        width: 155,
        height: 158,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Icon(item['icon'], size: 60, color: item['color']),
      ),
    );
  }
}




class CardSaya extends StatelessWidget {
  final IconData icon;
  final String teks;
  final Color warnaicon;
  final VoidCallback? onTap; // Tambahkan ini

  const CardSaya({
    super.key,
    required this.icon,
    required this.teks,
    required this.warnaicon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // Jalankan onTap ketika Card di klik
      child: Card(
        child: Column(
          children: <Widget>[
            Icon(icon, size: 50.0, color: warnaicon),
            Text(teks, style: const TextStyle(fontSize: 20.0)),
          ],
        ),
      ),
    );
  }
}


// class HalamanGabung extends StatefulWidget {
//   const HalamanGabung({super.key});

//   @override
//   State<HalamanGabung> createState() => _HalamanGabungState();
// }

// class _HalamanGabungState extends State<HalamanGabung>
//     with SingleTickerProviderStateMixin {
//   late TabController controller;

//   @override
//   void initState() {
//     super.initState();
//     controller = TabController(vsync: this, length: 4);
//   }

//   @override
//   void dispose() {
//     controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 1,
//         backgroundColor: Colors.white,
//         leading: Builder(
//           builder: (context) => IconButton(
//             icon: const Icon(Icons.menu, color: Colors.black),
//             onPressed: () {
//               Scaffold.of(context).openDrawer(); // membuka drawer
//             },
//           ),
//         ),
//         title: const Text(
//           'Toko buah & sayur',
//           style: TextStyle(color: Colors.black),
//         ),
//         actions: [
//           Row(
//             children: [
//               const Icon(Icons.search, color: Colors.black),
//               Stack(
//                 children: [
//                   IconButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (context) => CardPage()),
//                       );
//                     },
//                     icon: const Icon(Icons.shopping_cart, color: Colors.black),
//                   ),
//                   Positioned(
//                     top: 0,
//                     right: 3,
//                     child: Container(
//                       height: 20,
//                       width: 20,
//                       decoration: const BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.red,
//                       ),
//                       child: const Center(
//                         child: Text(
//                           "2",
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                       ),
//                     ),
//                   )
//                 ],
//               )
//             ],
//           ),
//         ],
//       ),

//       // ===== Tambahkan Drawer di sini =====
//       drawer: Drawer(
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: [
//             const DrawerHeader(
//               decoration: BoxDecoration(color: Colors.blue),
//               child: Text(
//                 'Toko Aulia',
//                 style: TextStyle(color: Colors.white, fontSize: 24),
//               ),
//             ),
//             ListTile(
//               leading: const Icon(Icons.home),
//               title: const Text('Home'),
//               onTap: () {
//               Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => HalamanGabung()),
//           );
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.search),
//               title: const Text('Search'),
//               onTap: () {
//               Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => headset.Headset()),
//           );
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.list),
//               title: const Text('List'),
//              onTap: () {
//               Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => HalamanGabung()),
//           );
//               },
//             ),
//                 ListTile(
//               leading: const Icon(Icons.person),
//               title: const Text('Person'),
//                 onTap: () {
//               Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => HalamanGabung()),
//           );
//               },
//             ),
//           ],
//         ),
//       ),

//       body: Container(
//         padding: const EdgeInsets.all(10),
//         child: TabBarView(
//           controller: controller,
//           children: const <Widget>[
//             komputer.Komputer(),
//             headset.Headset(),
//             radio.Radio(),
//             smartphone.Smartphone(),
//           ],
//         ),
//       ),

//       bottomNavigationBar: Material(
//         child: TabBar(
//           controller: controller,
//           tabs: const <Widget>[
//             Tab(icon: Icon(Icons.home)),
//             Tab(icon: Icon(Icons.search)),
//             Tab(icon: Icon(Icons.list)),
//             Tab(icon: Icon(Icons.person)),
//           ],
//           labelStyle:
//               const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
//         ),
//       ),
//     );
//   }
// }


class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final List<IconData> icons = [
      Icons.star,
      Icons.refresh,
      Icons.sync,
      Icons.person,
    ];

    return Scaffold( 
      backgroundColor: Colors.white,
      body: Center(
        child: GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          padding: const EdgeInsets.all(20),
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,
          children: icons.map((icon) {
            return InkWell(
              onTap: () {
                // cek kalau icon star yang di klik
                if (icon == Icons.star) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HalamanGabung()),
                  );
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                child: Icon(icon, size: 60, color: Colors.blue),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class HalamanEmpat extends StatelessWidget {
    const HalamanEmpat({super.key});
  @override 
  Widget build(BuildContext context)  {
    return Scaffold(
    appBar: AppBar(title: Text("MUSIC"),),
    body: Center(
      child: IconButton(
        icon: Icon(Icons.shopping_cart_checkout, size: 50.0, color: Colors.blue,),
          onPressed: () => Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HalamanLima())
        ),
      ),
        ),
    );
  }
}

class HalamanLima extends StatelessWidget {
    const HalamanLima({super.key});
  @override 
  Widget build(BuildContext context)  {
    return Scaffold(
    appBar: AppBar(title: Text("SPEAKER"),),
    body: Center(
      child: IconButton( 
      icon: Icon(Icons.star_border, size: 50.0, color: Colors.blue,),
      onPressed: () {
               Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HalamanEmpat()),
              );
      }
    ),
    ),
    );
  }
}


class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeContent(),
    );
  }
}


class CardPage extends StatefulWidget {
  const CardPage({super.key});

  @override 
  State<CardPage> createState() => _CardPageState();
}

class _CardPageState extends State<CardPage> {

  final data = Product(
    'jeruk',
    '2.000',
    '1 ',
    'assets/stra.png',
    'Secara umum sayuran dan buah-buahan merupakan sumber berbagai vitamin.'
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(
              context,
              MaterialPageRoute(builder: (context) => const HomeContent()),
            );
          },
        ),
        title: const Text(
          'Keranjang Saya',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Row(
            children: [
              const Icon(
                Icons.search,
                color: Colors.black,
                ),
                Stack(
                  children: [
                    IconButton(
                     onPressed: (() {}),
                     icon: const Icon(
                      Icons.shopping_cart,
                      color:Colors.black,
                     ),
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
                    )
                  ],
                )
            ],
          ),
        ]
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: GridView.count(
          crossAxisCount: 1,
          children: [
            Card(
              elevation: 2,
              shadowColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20),
              ),
              child: Column(
                children: [
                  Hero(
                    tag: data.image,
                    child: SizedBox(
                    width: 400,
                    child: Image.asset(data.image),
                   ),
                   ),
                ],
              ),
            ),
            Card(
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key,});

   @override
  Widget build(BuildContext context) => Drawer(
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[

        ],
      ),
    ),
  );
}

// import "package:flutter/material.dart";

// void main() {
//   runApp(MaterialApp(
//     home: HalamanSatu(key: Key("halaman_satu")),
//   ));
// }

// class HalamanSatu extends StatelessWidget {
//   const HalamanSatu({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.blue,
//         leading: Icon(Icons.home),
//         title: Text("Home"),
//         actions: <Widget>[
//           Icon(Icons.search),
//         ],
//       ),
//       body: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: <Widget>[
//           Icon(
//             Icons.local_pizza,
//             size: 70.0,
//             color: Colors.red,
//           ),
//           Icon(
//             Icons.donut_large,
//             size: 70.0,
//             color: Colors.pink,
//           ),
//           Icon(
//             Icons.cake,
//             size: 70.0,
//             color: Colors.pink,
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// void main(){
//   runApp(MaterialApp(
//     title: "Card & parsing",
//     home: HalamanSatu(),
//   ));
// }

// class HalamanSatu extends StatefulWidget {
//   @override
//   Widget build(BuildContext context){
//     return Scaffold(
//       appBar: AppBar(title: text("card& parsing"),),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(
//     title: "Card & Parsing",
//     home: HalSatu(),
//   ));
// }

// class HalSatu extends StatelessWidget {
//   const HalSatu({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Card & Parsing"),
//       ),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: <Widget>[
//           CardSaya(
//             icon: Icons.home,
//             teks: "Home",
//             warnaicon: const Color.fromARGB(255, 44, 44, 44),
//           ),
//           CardSaya(
//             icon: Icons.star,
//             teks: "Favorite",
//             warnaicon: Colors.pink,
//           ),
//           CardSaya(
//             icon: Icons.settings,
//             teks: "Settings",
//             warnaicon: Colors.blue,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class CardSaya extends StatelessWidget {
//   final IconData icon;
//   final String teks;
//   final Color warnaicon;

//   const CardSaya({
//     super.key,
//     required this.icon,
//     required this.teks,
//     required this.warnaicon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Column(
//         children: <Widget>[
//           Icon(
//             icon,
//             size: 50.0,
//             color: warnaicon,
//           ),
//           Text(
//             teks,
//             style: TextStyle(fontSize: 20.0),
//             textAlign: TextAlign.center,
//           ),
//         ],
//       ),
//     );
//   }
// }