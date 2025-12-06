 import 'package:flutter/material.dart';
class Setting extends StatelessWidget {
   const Setting({super.key});
 
   @override
   Widget build(BuildContext context) {
     return Scaffold(
    backgroundColor:Color.fromARGB(221, 230, 173, 215),
    body: Center(
        child: Text("setting page".toUpperCase(),style: TextStyle(fontSize: 30),),
      ),
      );
   }
 }
