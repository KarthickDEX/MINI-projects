import 'package:flutter/material.dart';
import 'package:flutter_drawer/pages/firstpage.dart';
import 'package:flutter_drawer/pages/secondpage.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Firstpage(),
      routes: {
        '/firstpage':(context)=>Firstpage(),
        '/secondpage':(context)=>Secondpage(),
      },
    );
  }
}