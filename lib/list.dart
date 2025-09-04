import 'package:flutter/material.dart';
import 'package:auliaa/data.dart';
import 'package:auliaa/item_widget.dart';

class List extends StatelessWidget {
  const List({super.key});

  void _goToNextPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(title: title),
      ),
    );
  }

  Widget buildHeader(BuildContext context) {
    return Container(
      
      color: const Color.fromARGB(155, 255, 255, 255),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 16,
        right: 16,
        bottom: 16,
      ),
      child: Row(
        children: [
        //baju
          Expanded(
            child: GestureDetector(
              onTap: () => _goToNextPage(context, "Dress"),
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 240, 240, 240),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/dress floral.png"),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Dress',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          //celana
          Expanded(
            child: GestureDetector(
              onTap: () => _goToNextPage(context, "Pants"),
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 238, 238, 238),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage("assets/celana kulot.png"),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Pants',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WAJIB ada build() di sini
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          buildHeader(context),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                ),
                itemCount: allDataMap.length,
                itemBuilder: (context, index) {
                  return ItemWidget(product: allDataMap[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  const DetailPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
    );
  }
}


  // @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           buildHeader(context), // Header di atas
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(10),
//               child: GridView.builder(
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   mainAxisSpacing: 10,
//                   crossAxisSpacing: 10,
//                   crossAxisCount: 2,
//                   childAspectRatio: 0.6,
//                 ),
//                 itemCount: DataBlouse.length,
//                 itemBuilder: (context, index) {
//                   return ItemWidget(product: DataBlouse[index]);
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


      // body: Container(
      //   child: Column(
      //     children: [
      //       GridView.builder(
      //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //           mainAxisSpacing: 10,
      //           crossAxisSpacing: 10,
      //           crossAxisCount: 2,
      //           childAspectRatio: 0.6,
      //         ),
      //         itemBuilder: (context, index) {
      //           return ItemWidget(product: DataBlouse[index]);
      //         },
      //         itemCount: DataBlouse.length,
      //       ),
      //       SizedBox(height: 20,),
      //       GridView.builder(
      //         gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //           mainAxisSpacing: 10,
      //           crossAxisSpacing: 10,
      //           crossAxisCount: 2,
      //           childAspectRatio: 0.6,
      //         ),
      //         itemBuilder: (context, index) {
      //           return ItemWidget(product: DataDress[index]);
      //         },
      //         itemCount: DataDress.length,
      //       ),
      //     ],
      //   ),
      // ),

// final List<Product> DataBlouse = [

//   Product(
//     'Blouse Casual',
//     '120.000',
//     'Ukuran: S, M, L',
//     'assets/blouse_casual.png',
//     'Blouse casual berbahan katun premium, adem dipakai, cocok untuk kegiatan sehari-hari maupun acara santai. Desain simple namun tetap stylish.',
//   ),
//   Product(
//     'Blouse Ruffle',
//     '135.000',
//     'Ukuran: S, M, L',
//     'assets/blouse_ruffle.png',
//     'Blouse dengan detail ruffle feminin, cocok untuk acara semi-formal atau casual meeting.',
//   ),
// ];

// final List<Product> DataDress = [
//    Product(
//     'Dress Floral',
//     '185.000',
//     'Ukuran: S, M, L, XL',
//     'assets/dress_floral.png',
//     'Dress motif bunga dengan potongan A-line yang feminim, cocok untuk acara formal maupun semi-formal.',
//   ),
//   Product(
//     'Maxi Dress Polos',
//     '200.000',
//     'Ukuran: S, M, L',
//     'assets/maxi_dress.png',
//     'Maxi dress polos berbahan chiffon lembut, ideal untuk acara pesta atau kondangan.',
//   ),
// ];
