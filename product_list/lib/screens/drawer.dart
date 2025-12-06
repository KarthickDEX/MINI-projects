import 'package:flutter/material.dart';
import 'package:product_list/screens/my_listtile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(172, 8, 49, 115),
      child: Column(
        children: [
          DrawerHeader(child: 
          Icon(Icons.shopping_bag,size: 70,color: Colors.amberAccent,),
          
          ),
          
            MyListtile(text: "cart".toUpperCase(),
           icon: Icons.shopping_cart, 
           onTap:(){}
          // Navigator.pushNamed(context,'/cart_pages');
           
           )
          
        ]

      ),
    );
  }
} 