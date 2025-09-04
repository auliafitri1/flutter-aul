import 'package:flutter/material.dart';
import 'data.dart';
import 'item_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});
 @override
  Widget build(BuildContext context) {
    return Container(
      child: GridView.builder(
       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
         mainAxisSpacing: 10, 
         crossAxisSpacing: 10,
          crossAxisCount: 2,
           childAspectRatio: 0.6,), 
           itemBuilder: (context, index)
           { return ItemWidget(
            product: allData[index]); }, itemCount: allData.length, ), );
    
  }
}

// class HalamanGabung extends StatefulWidget {
//   const HalamanGabung({super.key});

//   @override
//   State<HalamanGabung> createState() => _HalamanGabungState();
// }

// class _HalamanGabungState extends State<HalamanGabung> with SingleTickerProviderStateMixin {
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
//         backgroundColor: Colors.blue,
//         leading: const Icon(Icons.menu),
//         title: const Text("Home"),
//         actions: const [
//           Icon(Icons.search),
//         ],
//       ),

//       body: TabBarView(
//         controller: controller,
//         children: const <Widget>[
//           // Halaman Home hanya di Tab ke-0
//           HomeContent(),
//           komputer.Komputer(),
//           headset.Headset(),
//           smartphone.Smartphone(),
//           radio.Radio(),
//         ],
//       ),

//       bottomNavigationBar: Material(
//         color: const Color.fromARGB(255, 48, 100, 249),
//         child: TabBar(
//           controller: controller,
//           tabs: const <Widget>[
//             Tab(icon: Icon(Icons.home)),
//             Tab(icon: Icon(Icons.search)),
//             Tab(icon: Icon(Icons.list)),
//             Tab(icon: Icon(Icons.person)),
//           ],
//           labelStyle: const TextStyle(color: Colors.white),
//         ),
//       ),
//     );
//   }
// }


// class HomeContent extends StatelessWidget {
//   const HomeContent({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         const Icon(Icons.local_pizza, size: 70.0, color: Colors.blue),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             Icon(Icons.donut_large, size: 70.0, color: Colors.blue),
//             Icon(Icons.donut_large, size: 70.0, color: Colors.blue),
//             Icon(Icons.donut_large, size: 70.0, color: Colors.blue),
//           ],
//         ),
//         const Icon(Icons.cake, size: 70.0, color: Colors.blue),
//         const SizedBox(height: 10),
//         InkWell(
//           onTap: () {
//             // pindah halaman kalau perlu
//           },
//           child: const Text(
//             "Lanjut",
//             style: TextStyle(
//               color: Colors.blue,
//               decoration: TextDecoration.underline,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
