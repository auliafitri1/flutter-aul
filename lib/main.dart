import 'package:auliaa/data.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'menu.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_core/firebase_core.dart'; // ✅ Tambahkan ini

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized(); // ✅ Wajib sebelum async
  await Firebase.initializeApp(); // ✅ Inisialisasi Firebase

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
        child: Image.asset('assets/keranjang.png', width: 300),
      ),
    );
  }
}

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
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
        'page': const Halamanaul(),
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildIcon(context, items[0]),
                const SizedBox(width: 40),
                _buildIcon(context, items[1]),
              ],
            ),
            const SizedBox(height: 40),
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
  final VoidCallback? onTap;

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
      onTap: onTap,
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("MUSIC")),
      body: Center(
        child: IconButton(
          icon: const Icon(Icons.shopping_cart_checkout, size: 50.0, color: Colors.blue),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HalamanLima()),
          ),
        ),
      ),
    );
  }
}

class HalamanLima extends StatelessWidget {
  const HalamanLima({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SPEAKER")),
      body: Center(
        child: IconButton(
          icon: const Icon(Icons.star_border, size: 50.0, color: Colors.blue),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HalamanEmpat()),
            );
          },
        ),
      ),
    );
  }
}

class Halamanaul extends StatelessWidget {
  const Halamanaul({super.key});

  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await FirebaseAuth.instance.signInWithCredential(credential);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Berhasil!")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Gagal: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Google Login | Firebase"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () => signInWithGoogle(context),
          icon: const Icon(Icons.login, color: Colors.white),
          label: const Text(
            "Login dengan Google",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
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
      theme: ThemeData(primarySwatch: Colors.blue),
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
  final List<Product> allProducts = [
    ...allData,
    ...allDataList,
    ...dresses,
    ...akses,
    ...pants,
    ...allDataMap["Baju"]!,
    ...allDataMap["Rok"]!,
    ...allDataMap["Dress"]!,
  ]..shuffle();

  int get totalHarga {
    return makeup.fold(0, (sum, item) {
      final cleanPrice = item.price
          .replaceAll('Rp', '')
          .replaceAll('.', '')
          .replaceAll(',', '')
          .trim();
      final harga = int.tryParse(cleanPrice) ?? 0;
      final qty = int.tryParse(item.quantity) ?? 1;
      return sum + (harga * qty);
    });
  }

  String formatRupiah(int number) {
    final str = number.toString();
    final buffer = StringBuffer();
    int count = 0;

    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write('.');
      }
    }

    return "Rp ${buffer.toString().split('').reversed.join()}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Keranjang Saya',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: makeup.length,
        itemBuilder: (context, index) {
          final item = makeup[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              leading: Image.asset(
                item.image,
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(
                item.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${item.price} • Qty: ${item.quantity}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    makeup.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Total: ${formatRupiah(totalHarga)}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Checkout berhasil")),
                );
              },
              child: const Text("Checkout"),
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) => Drawer(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Text(
                  "Menu",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text("Home"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text("Keranjang"),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      );
}
