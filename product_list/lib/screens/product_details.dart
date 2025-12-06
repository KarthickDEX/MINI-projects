import 'package:flutter/material.dart';
import 'package:product_list/models/products.dart';

class ProductDetails extends StatelessWidget {
  final Products product;
  const ProductDetails({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      body: Column(
        children: [
          Image.network(product.image,
          height: 100,
          fit: BoxFit.contain,

          ),
          SizedBox(
            height: 16,
          ),
          Text(product.title)
          
        ],
      ),

    );
  }
}