
import 'package:flutter/material.dart';
import 'package:kumezon_app/models/products.dart';

class Shop extends ChangeNotifier{
//product for sale
final List<Products>_shop =[
 Products(

name: "Hoodie".toUpperCase(),
 price: 100,
 description:"Soft premium-blend hoodie designed for all-day ".toUpperCase(),
 imagePath: 'assets/hoodie.jpg',

 ),
 //product2
 Products(name: "Laptop".toUpperCase(), 
 price: 99,
 description: " Lightweight performance laptop built for speed and productivity".toUpperCase(),

 imagePath: 'assets/laptop.jpg'

 ),
 //product3
 Products(name:"iphone14".toUpperCase(), 
 price: 40, 
 description: "   A sleek smartphone with powerful performance ".toUpperCase(), 
 imagePath: 'assets/smartphone.jpg'
 ),
 //product4
 Products(name: "sneakers".toUpperCase(), 
 price: 50, 
 description:"Comfort-focused sneakers with breathable materials ".toUpperCase(),

 imagePath: 'assets/sneakers.jpg'
 ),
 //product5
  Products(name: "watch".toUpperCase(), 
 price: 500, 
 description:" A smart, stylish watch with health and activity tracking ".toUpperCase(),
 imagePath: 'assets/rendering-smart-home-device.jpg'),

];
//user cart
final List<Products> _cart=[];
//get product list
List<Products> get items => _shop;
//get user cart
List<Products> get cart => _cart;
//add item to cart
void addtocart(Products item){
  _cart.add(item);
  notifyListeners();

}
//remove item to cart
void removefromcart(Products item){
  _cart.remove(item);
  notifyListeners();
}

}