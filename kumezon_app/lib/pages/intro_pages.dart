import 'package:flutter/material.dart';
import 'package:kumezon_app/pages/b_components/my_button.dart';

class IntroPages extends StatelessWidget {
  const IntroPages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //logo
          Icon(Icons.shopping_bag,
          size: 72,
          color: Theme.of(context).colorScheme.inversePrimary,
          ),
         const SizedBox(height: 10),
          //title
           Text("Amazon lite".toUpperCase(),
           style: TextStyle(
            fontWeight:FontWeight.bold,
            fontSize: 24,
           ),
           ),
           const SizedBox(height: 10),
          //subtitle
          Text("premium quality products".toUpperCase(),
          style: TextStyle(
            color: Theme.of(context).colorScheme.inversePrimary,
          ),
          ),
          SizedBox(height: 15),
          //button
          MyButton(onTap:()=> Navigator.pushNamed(context, '/shop_pages'),
          child: Icon(Icons.arrow_forward),
          
          )
          
        ],

      )
      ),
    );
  }
}