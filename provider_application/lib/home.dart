import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_application/list_provider.dart';
import 'package:provider_application/second.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return  Consumer<NumbersListprovider>(
        builder: (context, numberProviderModel, child) =>  Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          numberProviderModel.add();
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(),
      body: 
         SizedBox(
          child: Column(
            children: [
              Text(numberProviderModel.numbers.last.toString(), style: TextStyle(fontSize: 18)),
              Expanded(
                child: ListView.builder(
                  itemCount:numberProviderModel.numbers.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Text(
                    numberProviderModel.numbers[index].toString(),
                      style: TextStyle(fontSize: 18),
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => Second(numbers: numberProviderModel.numbers),
                    ),
                  );
                },
                child: Text('Second'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
