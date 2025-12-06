import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:product_list/models/products.dart';

class Productservice {     
  final String baseUrl = 'https://fakestoreapi.com/products/';

  Future <List<Products>> fetchproducts() async{
    final Response = await http.get(Uri.parse(baseUrl));
    if(Response.statusCode == 200){
      final List<dynamic> data = jsonDecode(Response.body);
      return data.map((product)=> Products.fromJson(product)).toList();
      
    }else{
      throw Exception("failed to load product");
    }
  }
 
}