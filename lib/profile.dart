import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.grey[800],
        title: const Text(
          'Profil Saya',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Foto Profil
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://i.pinimg.com/736x/19/f4/c6/19f4c63914a04ed8284a969a690318fd.jpg',
                  ),
                  backgroundColor: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 15),

              // Nama dan Email
              const Text(
                'Aulia Fitri',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'auliafitri13090@smk.belajar.id',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 20),

              // Card Informasi
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      buildInfoRow(Icons.phone, "Nomor Telepon", "083848344688"),
                      const Divider(),
                      buildInfoRow(Icons.location_on, "Alamat", "Semarang, Indonesia"),
                      const Divider(),
                      buildInfoRow(Icons.shopping_bag, "Pesanan", "5 Pesanan Aktif"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Tombol Edit Profil
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: () {
                    // Aksi edit profil
                  },
                  child: const Text(
                    "Edit Profil",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // Widget untuk membuat baris informasi
  Widget buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[800]),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
        Text(
          value,
          style: TextStyle(color: Colors.grey[700]),
        ),
      ],
    );
  }
}
