import 'package:flutter/material.dart';
import 'package:kumezon_app/models/shop.dart';
import 'package:kumezon_app/pages/cart_page.dart';
import 'package:kumezon_app/pages/intro_pages.dart';
import 'package:kumezon_app/pages/shop_page.dart';
import 'package:kumezon_app/pages/themes/light_mode.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Shop(),
      child: MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPages(),
      theme: lightmode,
      routes:{
        '/intro_pages':(context)=> const IntroPages(),
        '/shop_pages':(context)=> const ShopPage(),
        '/cart_pages':(context)=> const CartPage(),
      },
    );
  }
}

