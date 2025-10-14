// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class GradientAul extends StatefulWidget {
  GradientAul({super.key});

  final List<String> gambar = ["m1.png", "m2.png", "m3.png", "m4.png"];

  @override
  GradientState createState() => GradientState();
}

class GradientState extends State<GradientAul> {
  @override
  void initState() {
    super.initState();
    timeDilation = 5.0; // hanya di-set sekali
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: FractionalOffset.topRight,
            end: FractionalOffset.bottomLeft,
            colors: [Colors.red, Colors.pink, Colors.yellow],
          ),
        ),
        child: PageView.builder(
          controller: PageController(viewportFraction: 0.8),
          itemCount: widget.gambar.length,
          itemBuilder: (BuildContext context, int i) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 22.0),
              child: Material(
                borderRadius: BorderRadius.circular(15.0),
                elevation: 10.0,
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    Hero(
                      tag: widget.gambar[i],
                      child: Material(
                        child: InkWell(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => Halbelanja(
                                gambar: widget.gambar[i],
                              ),
                            ),
                          ),
                          child: Image.asset(
                            "assets/${widget.gambar[i]}",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class Halbelanja extends StatefulWidget {
  final String gambar;

  const Halbelanja({super.key, required this.gambar});

  @override
  State<Halbelanja> createState() => HalbelanjaState();
}

class HalbelanjaState extends State<Halbelanja> {

Color warna=Colors.grey;

  void ubahwarna (Pilihan pilihan){
    setState(() {
      warna=pilihan.warna;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Produk"),
        backgroundColor: const Color.fromARGB(255, 243, 243, 243),
        actions: [
PopupMenuButton<String>(
  onSelected: (value) {
    final Pilihan p = listPilihan.firstWhere((element) => element.teks == value);
    ubahwarna(p); // memanggil setState untuk update warna
  },
  itemBuilder: (BuildContext context) {
    return listPilihan.map((Pilihan p) {
      return PopupMenuItem<String>(
        value: p.teks,
        child: Text(p.teks),
      );
    }).toList();
  },
),

        ],
      ),
      body: Stack(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                colors: [
                  Colors.blue,
                  warna,
                  Colors.black.withOpacity(0.5),
                ],
              ),
            ),
          ),
          Center(
            child: Hero(
              tag: widget.gambar,
              child: ClipOval(
                child: SizedBox(
                  width: 200.0,
                  height: 200.0,
                  child: Material(
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: Image.asset(
                        "assets/${widget.gambar}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Pilihan {
  const Pilihan({required this.teks, required this.warna});
  final String teks;
  final Color warna;
}

List<Pilihan> listPilihan = const <Pilihan>[
  Pilihan(teks: "Strength", warna: Colors.red),
  Pilihan(teks: "Agility", warna: Colors.green),
  Pilihan(teks: "Intelligence", warna: Colors.blue),
];
