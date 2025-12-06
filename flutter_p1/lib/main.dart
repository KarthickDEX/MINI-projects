
import 'package:flutter/material.dart';
import 'package:my_flutter_p1/pages/first_page.dart';
import 'package:my_flutter_p1/pages/home.dart';
import 'package:my_flutter_p1/pages/setting.dart';




void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstPage(),
      routes:{
        '/firstpage':(context)=>FirstPage(),
        '/homepage':(context)=>Home(),
        '/settingpage':(context)=>Setting(),
       

      },
 
    );
  }
}
