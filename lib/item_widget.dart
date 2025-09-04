import 'package:auliaa/data.dart';
import 'package:auliaa/product_detail.dart';
import 'package:flutter/material.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({
    super.key,
    required this.product,
  }); 
  final Product product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context){
          return ProductDetail(
            product: product,
            );
        }));
      },
      child: Card(
               elevation: 2,
              shadowColor: Colors.grey,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Hero(
                    tag: product.image,
                    child: SizedBox(
                    width: 150,
                    child: Image.asset(
                    product.image,
                    width: 150,
                    height: 120,
                    fit: BoxFit.cover,
                    ),
                   ),
                   ),
                    const SizedBox(height: 6),
      Text(
        'Rp ${product.price}',
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 2),
      Text(
        product.name,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color.fromARGB(255, 71, 71, 71)
        ),
      ),
      const SizedBox(height: 4),
      // 👉 ini deskripsi produk
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Text(
          product.description,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black54,
          ),
          maxLines: 2,           // supaya ga kepanjangan
          overflow: TextOverflow.ellipsis, 
        ),
      ),
      const Divider(height: 16, color: Colors.grey),
      
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.add_shopping_cart, size: 20, color: Color.fromARGB(255, 0, 0, 0)),
          SizedBox(width: 4),
          Text("Beli", style: TextStyle(color: Colors.black)),
                ],
            ),
            ],
          ),
         ),
        );
  }
}