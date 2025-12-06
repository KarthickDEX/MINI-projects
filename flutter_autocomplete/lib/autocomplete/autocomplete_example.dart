import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import './usermodel.dart' show Data, usermodel;


class AutocompleteExample extends StatefulWidget {
  const AutocompleteExample({super.key});

  @override
  State<AutocompleteExample> createState() => _AutocompleteExampleState();
  
}

class _AutocompleteExampleState extends State<AutocompleteExample> {
  usermodel? userdata;


  
@override
void initState() {
  super.initState();
  getfromapi();
} 
void getfromapi() async{
var response = await http.get(Uri.parse('https://reqres.in/api/users?page=2'));

setState(() {
  userdata = usermodel.fromJson(json.decode(response.body));
});

}
  @override
  Widget build(BuildContext context) {

    return SafeArea(
    child: Container(
      padding: EdgeInsets.all(16),
      child: Autocomplete<Data>(
      optionsBuilder:(TextEditingValue value){
        if(value.text.isEmpty){
          return List.empty();
        }
        return userdata!.data!.where((element)=> element.firstName!.toLowerCase().contains(value.text.toLowerCase())).toList();
      },
      fieldViewBuilder: (context, textEditingController, focusNode, Function onsubmit)=>TextField(
        controller: textEditingController,
        focusNode:focusNode,
        decoration: InputDecoration(hintText: "Typehere"),

      ),
      optionsViewBuilder: (context, onSelected,  Iterable<Data> dataList) {
        return Material(
          child: ListView.builder(
            itemCount: dataList.length,
            itemBuilder: (context,  index) {
              Data d =dataList.elementAt(index);
            return InkWell(
              onTap: () => onSelected(d),
              child: ListTile(
                title: Text(d.firstName!),
                leading: Image.network(d.avatar!,width: 50,height: 50,fit: BoxFit.fill,)
              
              ),
            );
            },
          ),
        );
        
      },
     
      onSelected: (value) => print(value.firstName) ,
      displayStringForOption: (Data d) =>'${d.firstName!} ${d.lastName!}',
      ),
      
    ),
    );
  }
}