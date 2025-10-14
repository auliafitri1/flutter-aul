import 'package:auliaa/afterlog.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class Log extends StatefulWidget {
  const Log({super.key});

  @override
  State<Log> createState() => LogState();
}

class LogState extends State<Log> {
  String _agama = "islam";
  String _jk = "";

  final List<String> agama = [
    "islam",
    "Kristen Katolik",
    "Kristen Protestan",
    "Hindu",
    "Budha",
  ];

  final TextEditingController controllerNama = TextEditingController();
  final TextEditingController controllerPass = TextEditingController();
  final TextEditingController controllerMoto = TextEditingController();

  void _pilihJk(String value) {
    setState(() {
      _jk = value;
    });
  }

  void _kirimdata() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Data Anda"),
          content: SizedBox(
            height: 200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text("Nama Lengkap : ${controllerNama.text}"),
                Text("Password     : ${controllerPass.text}"),
                Text("Moto Hidup   : ${controllerMoto.text}"),
                Text("Jenis Kelamin: $_jk"),
                Text("Agama        : $_agama"),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tutup"),
            ),
          ],
        );
      },
    );
  }

  // ✅ LOGIN GOOGLE fix terbaru
  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      UserCredential userCredential;

      if (kIsWeb) {
        // Web method terbaru — pakai signInSilently dulu
        final googleProvider = GoogleAuthProvider();
        userCredential =
            await FirebaseAuth.instance.signInWithPopup(googleProvider);
      } else {
        // Android / iOS
        final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
        if (googleUser == null) return;

        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        userCredential =
            await FirebaseAuth.instance.signInWithCredential(credential);
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Afterlog()),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Login berhasil! Selamat datang, ${userCredential.user?.displayName ?? ''}"),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login gagal: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.list),
        title: const Text("Formulir"),
        backgroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: controllerNama,
            decoration: InputDecoration(
              hintText: "Nama Lengkap",
              labelText: "Nama Lengkap",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controllerPass,
            obscureText: true,
            decoration: InputDecoration(
              hintText: "Password",
              labelText: "Password",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controllerMoto,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Moto Hidup",
              labelText: "Moto Hidup",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
            ),
          ),
          const SizedBox(height: 20),
          RadioListTile(
            value: "Laki-laki",
            title: const Text("Laki-laki"),
            groupValue: _jk,
            onChanged: (value) => _pilihJk(value!),
            activeColor: Colors.red,
            subtitle: const Text("Pilih ini jika anda Laki-laki"),
          ),
          RadioListTile(
            value: "Perempuan",
            title: const Text("Perempuan"),
            groupValue: _jk,
            onChanged: (value) => _pilihJk(value!),
            activeColor: Colors.red,
            subtitle: const Text("Pilih ini jika anda Perempuan"),
          ),
          const SizedBox(height: 20),
          Row(
            children: <Widget>[
              const Text(
                "Agama: ",
                style: TextStyle(fontSize: 15.0, color: Colors.pink),
              ),
              const SizedBox(width: 10),
              DropdownButton<String>(
                value: _agama,
                items: agama.map((String value) {
                  return DropdownMenuItem(value: value, child: Text(value));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _agama = value!;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 190, 79, 116),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: _kirimdata,
            child: const Text("OK"),
          ),
          const SizedBox(height: 25),
          Center(
            child: ElevatedButton.icon(
              onPressed: () => signInWithGoogle(context),
              icon: Image.asset('assets/g.png', height: 24),
              label: const Text(
                "Login dengan Google",
                style: TextStyle(color: Colors.black),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
