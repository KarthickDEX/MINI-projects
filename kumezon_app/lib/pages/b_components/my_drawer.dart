import 'package:flutter/material.dart';
import 'package:kumezon_app/pages/b_components/my_listtile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key, required Color backgroundColor});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
        //headerlogo
        Column(
          
          children: [
            DrawerHeader(child: Center(
              child: Icon(Icons.shopping_bag,
              size: 72,
              color: Theme.of(context).colorScheme.inversePrimary,
              ), 
              
              
            )
           
            ),
            MyListtile(text: "shop".toUpperCase(), 
            icon: Icons.home, 
            onTap:()=> Navigator.pop(context),
            ),
            SizedBox(height: 20),

            //cart tile

            MyListtile(text: "cart".toUpperCase(),
           icon: Icons.shopping_cart, 
           onTap:(){Navigator.pop(context);
          Navigator.pushNamed(context,'/cart_pages');
           } 
        
           ),
          SizedBox(height: 20),
          ],
        ),
      //exit tile
    
      Padding(
        padding: const EdgeInsets.only(bottom: 30.0),
        child: MyListtile(
        text: "exit".toUpperCase(), 
        icon: Icons.exit_to_app, 
        onTap:()=> Navigator.pushNamedAndRemoveUntil(context,'/intro_pages',(route)=>false),
        ),
      ),
      ],
      ),

     
      
      
    );
  }
}