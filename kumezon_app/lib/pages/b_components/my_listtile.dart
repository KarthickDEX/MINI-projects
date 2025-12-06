import 'package:flutter/material.dart';

class MyListtile extends StatelessWidget {
  final String text;
  final IconData icon;
 final void Function()? onTap;
  const MyListtile({
  super.key,
  required this.text,
  required this.icon,
  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.only(left: 30.0),
      leading:Icon(
        icon,
        color:Colors.grey,
        size: 40,
      ),
      title: Text(text.toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
      onTap: onTap,
    );
  }
}