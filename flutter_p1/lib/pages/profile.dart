import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(221, 230, 173, 215),
      body: Center(
        child: Text("profile page".toUpperCase(),style: TextStyle(fontSize: 30),),
      ),

    );
  }
}