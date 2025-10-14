import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import './main.dart';

class Adddata extends StatefulWidget {
  const Adddata({super.key});

  @override
  State<Adddata> createState() => _AdddataState();
}

class _AdddataState extends State<Adddata> {

  TextEditingController controllerCode = TextEditingController();
  TextEditingController controllerName = TextEditingController();
  TextEditingController controllerPrice = TextEditingController();
  TextEditingController controllerStock = TextEditingController();
  TextEditingController controllerImage = TextEditingController();

  void adddata() {
    var url = Uri.parse("http://10.0.2.2/my_store/adddata.php");

    http.post(url, body: {
      "itemcode": controllerCode.text,
      "itemname": controllerName.text,
      "price": controllerPrice.text,
      "stock": controllerStock.text,
      "image": controllerImage.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text(
          "Tambah Produk",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Input Data Barang",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(height: 25),

                _buildTextField(controllerCode, "Item Code", Icons.qr_code_2),
                _buildTextField(controllerName, "Item Name", Icons.shopping_bag),
                _buildTextField(controllerPrice, "Price", Icons.attach_money,
                    keyboard: TextInputType.number),
                _buildTextField(controllerStock, "Stock", Icons.inventory_2,
                    keyboard: TextInputType.number),
                _buildTextField(controllerImage, "Image URL", Icons.image),

                const SizedBox(height: 30),

                // Tombol ADD DATA
                ElevatedButton.icon(
                  onPressed: () {
                    adddata();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Tambah Data",
                    style: TextStyle(
                      fontSize: 16,
                      letterSpacing: 1,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {TextInputType keyboard = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.indigo),
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF3F4F6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.indigo, width: 1.5),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class Adddata extends StatefulWidget {
//   const Adddata({super.key});

//   @override
//   State<Adddata> createState() => _AdddataState();
// }

// class _AdddataState extends State<Adddata> {
//   TextEditingController controllerCode = TextEditingController();
//   TextEditingController controllerName = TextEditingController();
//   TextEditingController controllerPrice = TextEditingController();
//   TextEditingController controllerStock = TextEditingController();
//   TextEditingController controllerImage = TextEditingController();

//   void adddata() {
//     var url = Uri.parse("http://10.0.2.2/my_store/adddata.php");

//     http.post(url, body: {
//       "itemcode": controllerCode.text,
//       "itemname": controllerName.text,
//       "price": controllerPrice.text,
//       "stock": controllerStock.text,
//       "image": controllerImage.text,
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F7FB),
//       appBar: AppBar(
//         title: const Text(
//           "Tambah Produk",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.indigo,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//         elevation: 5,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Center(
//           child: Container(
//             width: 400,
//             padding: const EdgeInsets.all(25),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 10,
//                   offset: const Offset(0, 5),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Text(
//                   "Input Data Barang",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.indigo,
//                   ),
//                 ),
//                 const SizedBox(height: 25),

//                 _buildTextField(controllerCode, "Item Code", Icons.qr_code_2),
//                 _buildTextField(controllerName, "Item Name", Icons.shopping_bag),
//                 _buildTextField(controllerPrice, "Price", Icons.attach_money,
//                     keyboard: TextInputType.number),
//                 _buildTextField(controllerStock, "Stock", Icons.inventory_2,
//                     keyboard: TextInputType.number),
//                 _buildTextField(controllerImage, "Image URL", Icons.image),

//                 const SizedBox(height: 30),

//                 // Tombol ADD DATA
//                 ElevatedButton.icon(
//                   onPressed: () {
//                     adddata();
//                     Navigator.pop(context);
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//                     padding: const EdgeInsets.symmetric(vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                     elevation: 5,
//                   ),
//                   icon: const Icon(Icons.add, color: Colors.white),
//                   label: const Text(
//                 "Simpan",
//                     style: TextStyle(
//                       fontSize: 16,
//                       letterSpacing: 1,
//                       color: Colors.indigo,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(TextEditingController controller, String label, IconData icon,
//       {TextInputType keyboard = TextInputType.text}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: TextField(
//         controller: controller,
//         keyboardType: keyboard,
//         decoration: InputDecoration(
//           prefixIcon: Icon(icon, color: Colors.indigo),
//           labelText: label,
//           filled: true,
//           fillColor: const Color(0xFFF3F4F6),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: const BorderSide(color: Colors.indigo, width: 1.5),
//           ),
//         ),
//       ),
//     );
//   }
// }
