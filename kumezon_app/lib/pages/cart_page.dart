import 'package:flutter/material.dart';
import 'package:kumezon_app/models/products.dart';
import 'package:kumezon_app/models/shop.dart';
import 'package:kumezon_app/pages/b_components/my_button.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void removeitemfromcart(BuildContext context,Products product){
    showDialog(context: context, builder:(context)=>AlertDialog(
      content: Text("remove this item from your cart?".toUpperCase()),
      actions: [
        MaterialButton(onPressed:()=>Navigator.pop(context),
        child: Text("cancel"),
        ),
        //yes
        MaterialButton(onPressed: (){
          Navigator.pop(context);
          context.watch<Shop>().removefromcart(product);
        },
        child: Text(("yes"),),
        )
      ],

    ),);
    
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<Shop>().cart;
    return Scaffold(
         appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      title: Text("Cart page".toUpperCase(),
      style: TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.inversePrimary,
      ),
      ),

    ),
    body: Column(
      children: [
      Expanded(child: cart.isEmpty?Center(
        child: Text("your cart is empty".toUpperCase()),)
      :ListView.builder(
        itemCount: cart.length,
        itemBuilder: (BuildContext context, int index) {
          final item =cart[index];
          return ListTile(
            title: Text(item.name),
            subtitle: Text(item.price.toString()),
            trailing: IconButton(
            onPressed: ()=>removeitemfromcart(context,item),
            icon: Icon(Icons.remove)),
          ) ;
        },
      ),
      ),
      Padding(
        padding: const EdgeInsets.all(50.0),
        child: MyButton(onTap: () => payButtonpressd(context),child: Text("pay now".toUpperCase(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),),
      )
      ],
    ),
    
    );
  }
  
  void payButtonpressd(BuildContext context){
    showDialog(context: context, builder: (context)=> AlertDialog(
      content: Text("user wants to pay".toUpperCase(),textAlign:TextAlign.center,style:  TextStyle(fontWeight: FontWeight.bold,fontSize: 15,),),
    ));
  }
  
}