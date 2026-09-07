import 'package:flutter/material.dart';
import 'package:flutter_lectures/products/product_model.dart';

class ProductDetails extends StatelessWidget {
  ProductDetails(this.productModel);
  ProductModel productModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.network(productModel.image!),
          Text(productModel.title!),
        ],
      ),
    );
  }
}
