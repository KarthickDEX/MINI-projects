import 'package:flutter/material.dart';
import 'package:flutter_autocomplete/autocomplete/autocomplete_example.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),

      home: const Home(),

    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 247, 251),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(208, 162, 122, 204),
        title:  Text("users".toUpperCase(),
        style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,color:Color.fromARGB(255, 226, 217, 219)),
        ),
        centerTitle: true,
      ),
      body: const AutocompleteExample(),
      
    );
  }
}
