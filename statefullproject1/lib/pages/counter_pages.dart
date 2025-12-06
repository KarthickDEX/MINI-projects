import 'package:flutter/material.dart';
class CounterPages extends StatefulWidget {
  const CounterPages({super.key});

  @override
  State<CounterPages> createState() => _CounterPagesState();
}

class _CounterPagesState extends State<CounterPages> {
  int counter=0;
  void incrementcounter(){
    setState(() {
      counter++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(centerTitle:true,backgroundColor: const Color.fromARGB(84, 222, 96, 229)  ,title: Text("counter page".toUpperCase(),style: TextStyle(color: const Color.fromARGB(255, 250, 250, 250),fontSize: 30,
      ),
      ),
      ),
      body:Center(child:Column(
        mainAxisAlignment:MainAxisAlignment.center,
        children: [
          Text("you push the button many times".toUpperCase()),
          Text(counter.toString(),
          style: TextStyle(fontSize: 30),
          ),
          ElevatedButton(onPressed:incrementcounter,child: Text("increment".toUpperCase()),)
        ],
      ),
      ),

    );
  }
}