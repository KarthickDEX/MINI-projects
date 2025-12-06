import 'package:flutter/material.dart';
import 'package:product_list/models/products.dart';
import 'package:product_list/screens/product_details.dart';


class Productlist extends StatelessWidget {
  final List<Products> products;
                
  const Productlist({super.key,required this.products, });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: ScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 5,
      crossAxisSpacing: 10.0,
      mainAxisSpacing: 10.0,
      childAspectRatio: 2/3,
      
      ),
      itemCount: products.length,
      itemBuilder: (context, index){
        final product = products[index];
        
        return GestureDetector(
          onTap: () {
            Navigator.push(context,MaterialPageRoute(builder: (context)=> ProductDetails(product:product)));
          },
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //image
                Expanded(child: ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  child: Image.network(product.image,fit: BoxFit.contain,
                  width: double.infinity,
                  ),
                )
                ),
                 //name
                Text(
                  product.title,
                  maxLines: 10,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                   '/${product.price.toStringAsFixed(2)}',
                   
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color:Color.fromARGB(255, 3, 99, 22),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              
              ],
            ),
          ),
        );
      }
    );
  }
}