import 'package:flutter/material.dart';
import 'package:statefullproject1/pages/counter_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterPages(
      ),
    );
  }
}