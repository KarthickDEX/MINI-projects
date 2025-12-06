
import 'dart:math';

import 'package:calculator_app/button_values.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String number1="";
  String operand="";
  String number2="";
  @override
  Widget build(BuildContext context) {

final screenHeight = MediaQuery.of(context).size.height;
final double maxButtonGridHeight = min(screenHeight * 0.65, 650);

    return Scaffold(
         body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: FittedBox(
                fit: BoxFit.contain,
                child: Text(
                  "$number1$operand$number2".isEmpty ? "0" : "$number1$operand$number2",
                  style: const TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ),
          ),
        ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: maxButtonGridHeight,
            ),
            child: GridView.builder(
             
              physics: const NeverScrollableScrollPhysics(),
             
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: Btn.buttonValues.length,
              itemBuilder: (context, index) {
                final value = Btn.buttonValues[index];
                return buildButton(value);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(value){
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Material(
        color:getBtnColor(value),
        clipBehavior: Clip.hardEdge,
        shape: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white24
          ),
          borderRadius: BorderRadius.circular(100),
        ),
        child: InkWell(
          onTap: () => onBtnTap(value),
          child: Center(
          child: Text(value,
          style:const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
          )
            ),
        ),
      ),
    );
 }
//function for buttontap..
void onBtnTap(String value){
 
    if(value == Btn.del){
      delete();
      return;
    }
    if(value == Btn.clr){
      clearAll();
      return;
    }

    if(value == Btn.per){
    convertTopercentage();
      return;
    }
    if(value == Btn.calculate){
      calculate();
      return;
    }
    appendValue(value);
  
}
void calculate(){
  if(number1.isEmpty) return;
  if(operand.isEmpty) return;
  if(number2.isEmpty) return;

  double num1=double.parse(number1);
  double num2=double.parse(number2);
   var result = 0.0;
   switch(operand){
    case Btn.add:
    result = num1 + num2;
    break;
    case Btn.subtract:
    result = num1 - num2;
     break;
    case Btn.multiply:
    result = num1 * num2;
     break;
       case Btn.divide:
    result = num1 / num2;
     default:

   }
   setState(() {
     
     number1="$result";

     if(number1.endsWith(".0")){
      number1 = number1.substring(0, number1.length -2);
     }

     operand="";
     number2="";
   });
}



void clearAll(){
  setState(() {
  number1="";
  operand="";
  number2="";
  });

}
void convertTopercentage(){
  if(number1.isNotEmpty && operand.isNotEmpty && number2.isNotEmpty){
    calculate();
    

  }
  if(operand.isNotEmpty){
    return;
  }
  final number =  double.parse(number1);
  setState(() {
    number1 = "${(number/100)}";
    operand ="";
    number2="";
  });

}





void delete(){
  if(number2.isNotEmpty){
    number2 = number2.substring(0,number2.length -1);
  }else if(operand.isNotEmpty){
    operand="";
  }else if(number1.isNotEmpty){
    number1=number1.substring(0,number1.length-1);
  }
  setState(() {
    
  });

}
void appendValue(String value){
  if(value != Btn.dot && int.tryParse(value)== null){
    if(operand.isNotEmpty && number2.isNotEmpty){
      calculate();

    }
    operand=value;

  }else if(number1.isEmpty || operand.isEmpty){
    if(value== Btn.dot && number1.contains(Btn.dot))return;
     if(value== Btn.dot && (number1.isEmpty || number1==Btn.n0)){
      value ="0.";

     }
     number1 += value;
  
  }else if(number2.isEmpty || operand.isNotEmpty){
    if(value== Btn.dot && number2.contains(Btn.dot))return;
     if(value== Btn.dot && (number2.isEmpty || number2==Btn.n0)){
      value ="0.";
    }
    number2 +=value;
  }
  setState(() {});

}




//Button color... 
 Color getBtnColor(value){
  return [Btn.del,Btn.clr].contains(value)?Colors.blueGrey:[
          Btn.per,
          Btn.multiply,
          Btn.add,
          Btn.subtract,
          Btn.divide,
          Btn.calculate,
        ].contains(value)?Colors.orange:Colors.black87;
 }
}