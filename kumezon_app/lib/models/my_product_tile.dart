import 'package:flutter/material.dart';
import 'package:kumezon_app/models/products.dart';
import 'package:kumezon_app/models/shop.dart';
import 'package:provider/provider.dart';

class MyProductTile extends StatelessWidget {
  final Products products;
  const MyProductTile({super.key, required this.products});
  //add to cart
  void addtocart(BuildContext context){
    //show one dialoge box
    showDialog(context: context, builder:(context)=>AlertDialog(
      content: Text("Add this to your cart?".toUpperCase()),
      actions: [
        MaterialButton(onPressed:()=>Navigator.pop(context),
        child: Text("cancel"),
        ),
        //yes
        MaterialButton(onPressed: (){
          Navigator.pop(context);
          context.read<Shop>().addtocart(products);
        },
        child: Text(("yes"),),
        )
      ],

    ),);

  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20)
      ),
      margin: const EdgeInsets.all(10),
      padding: EdgeInsets.all(25),
      width: 350,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
       Column(children: [
           //productimage
          AspectRatio(
            aspectRatio: 1,
            
            child: Container(
            
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.inversePrimary,
            borderRadius: BorderRadius.circular(25)),
            
            width: double.maxFinite,
            
            // padding: EdgeInsets.all(25),
            child: ClipRRect(
             borderRadius: BorderRadius.circular(25),
            child: Image.asset(products.imagePath,fit:BoxFit.cover,)),
            
            )
          ),

          const SizedBox(height: 25,),
          //product name
          Text(products.name,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          ),

          SizedBox(height: 20,),
          //product description
          Center(
            child: Text(products.description, 
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.inversePrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            ),
          ),
       ],
       ),
          SizedBox(height: 20,),

          //price + add to cart
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text( '\$ ${products.price.toStringAsFixed(2)}'),
              // add to cart button
              Container(
                decoration: BoxDecoration(color:Theme.of(context).colorScheme.inversePrimary,
                
                borderRadius: BorderRadius.circular(10),
              ),
                child: IconButton(onPressed: ()=> addtocart(context), icon:Icon(Icons.add))),
            ],
          )
        ],
      ),
    );
  }
}