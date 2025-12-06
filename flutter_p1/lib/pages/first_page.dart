import 'package:flutter/material.dart';
import 'package:my_flutter_p1/pages/home.dart';
import 'package:my_flutter_p1/pages/profile.dart';
import 'package:my_flutter_p1/pages/setting.dart';

 class FirstPage extends StatefulWidget {
    FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
   int selectedIndex = 0;
   void navigatebottombar(int index){
    setState(() {
      selectedIndex=index;
    });
   }

final List _pages=[
  Home(),
  Profile(),
  Setting(),
];

   @override
   Widget build(BuildContext context) {
    return Scaffold(
    appBar:AppBar(title: Text("first page".toUpperCase(),style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0),fontSize: 30,),),backgroundColor:Color.fromARGB(200, 221, 90, 165),centerTitle: true,
    ),
    body:_pages[selectedIndex] ,
  
    bottomNavigationBar: BottomNavigationBar(
      currentIndex:selectedIndex,
      onTap: navigatebottombar,
    items:[
      //home
      BottomNavigationBarItem(icon:Icon(Icons.home),label: 'HOME'),
      //profile
      BottomNavigationBarItem(icon: Icon(Icons.person),label: 'PROFILE'),
      //setting
      BottomNavigationBarItem(icon: Icon(Icons.settings),label: 'SETTINGS')
    ]
    ),
  );
 }
}