import 'package:auliaa/data.dart';
import 'package:flutter/material.dart';
import 'package:auliaa/item_widget.dart';

class Dres extends StatefulWidget {
  const Dres({super.key});

  @override
  State<Dres> createState() => DresState();
}

class DresState extends State<Dres> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        title: const Text(
          'Dress',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // nanti bisa ditambah pencarian
            },
            icon: const Icon(Icons.search, color: Colors.black),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          crossAxisCount: 2,
          childAspectRatio: 0.6,
        ),
        itemCount: dresses.length,
        itemBuilder: (context, index) {
          return ItemWidget(
            product: dresses[index],
          );
        },
      ),
    );
  }
}
