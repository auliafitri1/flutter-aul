// ignore_for_file: camel_case_types

import 'package:auliaa/data.dart';
import 'package:flutter/material.dart';
import 'package:auliaa/item_widget.dart';

class Pants extends StatefulWidget {
  const Pants({super.key});

  @override
  State<Pants> createState() => PantsState();
}

class PantsState extends State<Pants> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        title: const Text(
          'Pants',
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
        itemCount: pants.length,
        itemBuilder: (context, index) {
          return ItemWidget(
            product: pants[index],
          );
        },
      ),
    );
  }
}
