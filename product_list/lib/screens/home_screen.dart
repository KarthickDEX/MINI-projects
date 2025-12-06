import 'package:flutter/material.dart';
import 'package:product_list/models/products.dart';
import 'package:product_list/models/services/productservice.dart';
import 'package:product_list/screens/drawer.dart';
import 'package:product_list/widgets/productlist.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Products>> _products;
  List<Products> _allProducts = [];
  List<Products> _filteredProducts = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _products = Productservice().fetchproducts();
    _products.then((data) {
      _allProducts = data;
      _filteredProducts = data;
      setState(() {});
    });

    _searchController.addListener(_filterProduct);
  }

  void _filterProduct() {
    final query = _searchController.text.toLowerCase();

    setState(() {
      if (query.isEmpty) {
        _filteredProducts = _allProducts;
      } else {
        _filteredProducts = _allProducts
            .where((product) => product.title.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_filteredProducts.isEmpty && _searchController.text.isNotEmpty) {
      return const Center(
        child: Text('No products found matching your search.'),
      );
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(200, 45, 84, 156),
      drawer: MyDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.yellow,
        title: Center(
          child: Text(
            "foldkart".toUpperCase(),
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              fontStyle: FontStyle.italic,
              color: const Color.fromARGB(244, 25, 37, 205),
            ),
          ),
        ),
      ),
      body: FutureBuilder<List<Products>>(
        future: _products,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Text('error ${snapshot.error}');
          }
          if (_allProducts.isEmpty) {
            _allProducts = snapshot.data!;
            _filteredProducts = List<Products>.from(_allProducts);
          }
          SizedBox(height: 20);
          return Column(
            children: [
            TextField(
              controller: _searchController,
              cursorColor: Colors.amber,
              style: TextStyle(color:Color.fromARGB(255, 0, 0, 0)),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color.fromARGB(255, 239, 236, 236),
                hintText: 'search products',
                border: OutlineInputBorder(
                ),

              ),
            ),
            Expanded(
              child: Productlist(products:_filteredProducts,),
              ),
            ]
          );

          // return CustomScrollView(

          //   slivers: [
          //     SliverAppBar(
          //       floating: true,
          //       pinned: true,
          //       snap: true,
          //       expandedHeight: 10,
          //       flexibleSpace: Padding(padding: EdgeInsets.only(top: 0),
          //       child: TextField(
          //         controller: _searchController,
          //         decoration: InputDecoration(
          //           hintText: 'search products',
          //           border: OutlineInputBorder(),
          //         ),
          //       ),
          //       )
          //     ),
          //     SliverToBoxAdapter(
          //       child: Productlist(products:_filteredProducts,),
          //     )

          //   ],
          // );
        },
      ),
    );
  }
}
