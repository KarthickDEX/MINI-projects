import 'package:flutter/material.dart';
import 'package:flutterdrawer2/page/first_page.dart';
import 'package:flutterdrawer2/page/homepage.dart';
import 'package:flutterdrawer2/page/setting_page.dart';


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
        '/homepage':(context)=>Homepage(),
        '/settingpage':(context)=>SettingPage(),
      },
     
     
    );
  }
}