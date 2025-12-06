import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_application/list_provider.dart';


class Second extends StatefulWidget {
  const Second({super.key, required List<int> numbers,});

  @override
  State<Second> createState() => _SecondState();
}

class _SecondState extends State<Second> {
  
  @override
  Widget build(BuildContext context) {
    return  Consumer<NumbersListprovider>(
        builder: (context, NumbersListprovider, child) =>  Scaffold(
      floatingActionButton: FloatingActionButton(
      onPressed:(){
        NumbersListprovider.add();
     
      },
      child: Icon(Icons.add),
      ),
      appBar: AppBar(),
      body: 

         SizedBox(
          child: Column(
            children: [
              Text(NumbersListprovider.numbers.last.toString(),
              style: TextStyle(fontSize: 18),),
              Container(
                height: 300,
                width: double.maxFinite,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: NumbersListprovider.numbers.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Text(NumbersListprovider.numbers[index].toString(),
                    style: TextStyle(fontSize: 18),
                    );
                  },
                ),
              )
            ],
          ),
          
        ),
      ),


    );
  }
}