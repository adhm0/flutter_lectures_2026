import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_lectures/products/product_model.dart';

class ProductsController extends ChangeNotifier {
  ProductsController() {
    getPosts();
  }
  Dio dio = Dio();
  ProductStates state = ProductStates.INITIAL;
  List<ProductModel> products = [];
  getPosts() async {
    state = ProductStates.LOADING;
    notifyListeners();
    print('*******************Get Posts Called');
    try {
      final response = await dio.get('https://dummyjson.com/products');
      print(response.data['products']);
      List rawData = response.data['products'];
      products = rawData.map((e) {
        return ProductModel.fromJson(e);
      }).toList();

      if (products.length == 0) {
        state = ProductStates.EMPTY;
      } else {
        state = ProductStates.SUCCESS;
      }
      notifyListeners();
    } catch (e) {
      state = ProductStates.ERROR;
      notifyListeners();
    }
  }
}

enum ProductStates { INITIAL, LOADING, ERROR, SUCCESS, EMPTY }
