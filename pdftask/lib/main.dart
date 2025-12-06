import 'package:flutter/material.dart';
import 'package:pdftask/Students_details.dart';
import 'package:pdftask/intro_page.dart';
import 'package:pdftask/models/provider/student_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => StudentProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,

      ),
      home: IntroPage(),
      routes:{
        '/intro_page':(context)=>  IntroPage(),
        '/students_page':(context)=> StudentsDetails(),
      },
    );
  }
}

