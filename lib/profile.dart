
import 'package:auliaa/log.dart';
import 'package:flutter/material.dart';
import 'edit_profilepage.dart';





class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  // Data awal profil
  String name = "Fitri";
  String email = "auliafitri13090@smk.belajar.id";
  String phone = "083848344688";
  String address = "Semarang, Indonesia";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        leading: TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Log(),
              ), // memanggil Widget
            );
          },
          child: const Text(
            "Login",
            style: TextStyle(
              color: Color.fromARGB(255, 36, 36, 36),
              fontSize: 12,
            ), // kecil
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Foto profil
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: const NetworkImage(
                    'https://i.pinimg.com/736x/19/f4/c6/19f4c63914a04ed8284a969a690318fd.jpg',
                  ),
                  backgroundColor: Colors.grey[400],
                ),
              ),
              const SizedBox(height: 15),

              // Nama
              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),

              // Email
              Text(
                email,
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),

              const SizedBox(height: 20),

              // Card info
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      buildInfoRow(Icons.phone, "Nomor Telepon", phone),
                      const Divider(),
                      buildInfoRow(Icons.location_on, "Alamat", address),
                      const Divider(),
                      buildInfoRow(
                        Icons.shopping_bag,
                        "Pesanan",
                        "5 Pesanan Aktif",
                      ),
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
                  onPressed: () async {
                    final updatedData = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfilepage(
                          name: name,
                          email: email,
                          phone: phone,
                          address: address,
                        ),
                      ),
                    );

                    if (updatedData != null) {
                      setState(() {
                        name = updatedData["name"];
                        email = updatedData["email"];
                        phone = updatedData["phone"];
                        address = updatedData["address"];
                      });
                    }
                  },

                  child: const Text(
                    "Edit Profil",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey[700]),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}









// class Log extends StatelessWidget {
//   const Log({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             Image(
//               image: AssetImage("assets/1.jpg"),
//               width: 200,
//             ),
//             SizedBox(height: 20),
//             // Image(
//             //   image: NetworkImage(
//             //     "https://i.pinimg.com/736x/cf/17/12/cf1712ceb5006c6985f5ef4b9d9fb469.jpg",
//             //   ),
//             //   width: 200,
//             // ),
//           ],
//         ),
//       ),
//     );
//   }
// }

 