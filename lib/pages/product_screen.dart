import 'dart:convert';
import 'dart:developer';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kevlia_task/model/product_model.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  Future<ProductsModel> getProduct() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products/1'),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        ProductsModel product = ProductsModel.fromJson(jsonResponse);
        return product;
      } else {
        throw Exception(
          'Failed to load product with status code: ${response.statusCode}',
        );
      }
    } catch (e) {
      log('An error occurred during fetching: $e');
      throw Exception('An error occurred during fetching: $e');
    }
  }

  late Future<ProductsModel> _productFuture;

  @override
  void initState() {
    super.initState();
    _productFuture = getProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.indigo,
        title: const Text(
          "Product Screen",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
        automaticallyImplyLeading: true,
      ),

      body: FutureBuilder<ProductsModel>(
        future: _productFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            final ProductsModel product = snapshot.data!;

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: product.toString().length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 5,
                        color: Colors.teal,
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const SizedBox(height: 15),
                            Text(
                              "ID: ${product.id}",
                              style: const TextStyle(
                                color: Colors.cyanAccent,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Title: ${product.title}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Description: ${product.description}",
                              style: const TextStyle(
                                color: Colors.orangeAccent,
                                fontSize: 18,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Category: ${product.category}",
                              style: const TextStyle(
                                color: Colors.deepPurpleAccent,
                                fontSize: 19,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Price: \$${product.price}",
                              style: const TextStyle(
                                color: Colors.greenAccent,
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Discount: ${product.discountPercentage}%",
                              style: const TextStyle(
                                color: Colors.pinkAccent,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Rating: ${product.rating}",
                              style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Stock: ${product.stock}",
                              style: const TextStyle(
                                color: Colors.lightBlueAccent,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        )

                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            return const Center(child: Text("No product data found."));
          }
        },
      ),
    );
  }
}
