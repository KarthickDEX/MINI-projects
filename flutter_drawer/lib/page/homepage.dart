import 'package:flutter/material.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(centerTitle: true, backgroundColor:Color.fromARGB(216, 137, 8, 8),title: Text("homepage".toUpperCase(),style: TextStyle(color: const Color.fromARGB(230, 239, 221, 16)),
      ),
      ),
    );
  }
}