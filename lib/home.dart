import 'package:flutter/material.dart';
import 'data.dart';
import 'item_widget.dart';
import 'main.dart';
import 'menu.dart';


class Home extends StatelessWidget {
  const Home({super.key});
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerAul(
        ItemPilihan: (index) {
          Navigator.pop(context);
        },
      ), 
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
      body: GridView.builder(
       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
         mainAxisSpacing: 10, 
         crossAxisSpacing: 10,
          crossAxisCount: 2,
           childAspectRatio: 0.6,), 
           itemBuilder: (context, index)
           { return ItemWidget(
            product: allProducts[index]); }, itemCount: allProducts.length, ), );
    
  }
}

