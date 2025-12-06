import 'package:flutter/material.dart';
import 'package:kumezon_app/models/my_product_tile.dart';
import 'package:kumezon_app/models/shop.dart';

import 'package:kumezon_app/pages/b_components/my_drawer.dart';
import 'package:provider/provider.dart';


class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
final products = context.watch<Shop>().items;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      title: Text("shop page".toUpperCase(),
      style: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.inversePrimary,
      ),
      ),
      actions: [
        IconButton(onPressed: ()=>Navigator.pushNamed(context, '/cart_pages'), icon: Icon(Icons.shopping_cart_outlined))
      ],
      ),
      drawer: MyDrawer(
        backgroundColor:Theme.of(context).colorScheme.surface,
      ),
      body: ListView(children: [
        SizedBox(height: 70,),
        //shop subtitle
        Center(
          child: Text("pick from a  list of premium products".toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).colorScheme.inversePrimary,
            fontSize: 30,
          ),
          ),
        ),
        SizedBox(height: 50,),
        //product list
     SizedBox(
      height: 600,
    child :ListView.builder(
  itemCount: products.length,
  padding: EdgeInsets.all(15),
  scrollDirection: Axis.horizontal,
  itemBuilder: (context, index) {
    final product = products[index];
    return MyProductTile(products: product);
  },
)
     
     
    )
      ],),
      

    );
  }
}