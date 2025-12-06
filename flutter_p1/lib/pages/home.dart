 import 'package:flutter/material.dart';
 class Home extends StatelessWidget {
   const Home({super.key});
 
   @override
   Widget build(BuildContext context) {
     return Scaffold(
    backgroundColor:Color.fromARGB(221, 230, 173, 215),
      body: Center(
        child: Text("Home page".toUpperCase(),style: TextStyle(fontSize: 30),),
      ),
     
     );
   }
 }