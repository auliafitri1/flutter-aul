// ignore_for_file: unnecessary_new, unused_import

import 'package:auliaa/halakses.dart';
import 'package:auliaa/haldress.dart';
import 'package:auliaa/halmake.dart';
import 'package:auliaa/halpants.dart';
import 'package:flutter/material.dart';
import 'package:auliaa/data.dart';
import 'package:auliaa/item_widget.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';

class List extends StatelessWidget {
  const List({super.key});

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
              onTap: () {
                Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Dres()),
                      );
              },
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
              onTap: () => {
                Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => (Pants())),
                      ),
              },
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

            Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Aksesoris()),
                      );
              },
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
                      backgroundImage: AssetImage("assets/ak1.png"),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aksesoris',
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

          
            Expanded(
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Makeup()),
                      );
              },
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
                      backgroundImage: AssetImage("assets/m1.png"),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'makeup',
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
                itemCount: allProducts.length,
                itemBuilder: (context, index) {
                  return ItemWidget(product: allProducts[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}




  