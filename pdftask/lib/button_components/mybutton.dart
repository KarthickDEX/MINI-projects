import 'package:flutter/material.dart';

class Mybutton extends StatelessWidget {
  final void Function()? onTap;
  final Widget child;
  const Mybutton({super.key,this.onTap,required this.child});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
         onTap:onTap,
      child: Container(
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(20)
      ),
      padding: EdgeInsets.all(25),
        
        child: child,
      ),
    );
  }
}