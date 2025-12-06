import 'package:flutter/material.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, backgroundColor:Color.fromARGB(244, 221, 111, 156),title: Text("firstpage".toUpperCase(),
      ),
      ),
      body: Center(
        child: ElevatedButton( child:Text("go to secondpage"),
        onPressed: () {
          Navigator.pushNamed(context,'/secondpage');
        },
        ),
      ),
    );
  }
}