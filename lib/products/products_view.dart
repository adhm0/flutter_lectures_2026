import 'package:flutter/material.dart';
import 'package:flutter_lectures/products/product_details.dart';
import 'package:flutter_lectures/products/products_controller.dart';
import 'package:provider/provider.dart';

class ProductsView extends StatelessWidget {
  const ProductsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductsController(),
      child: Consumer<ProductsController>(
        builder: (context, value, child) {
          return Scaffold(
            appBar: AppBar(title: Text('Api Lecture')),
            body: value.state == ProductStates.LOADING
                ? Center(child: CircularProgressIndicator())
                : value.state == ProductStates.EMPTY
                ? Center(child: Icon(Icons.hourglass_empty, size: 60))
                : value.state == ProductStates.ERROR
                ? Center(child: Icon(Icons.error, size: 60, color: Colors.red))
                : RefreshIndicator(
                    onRefresh: () async {
                      value.getPosts();
                    },
                    child: ListView.builder(
                      itemCount: value.products.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ProductDetails(value.products[index]),
                              ),
                            );
                          },
                          leading: Container(
                            height: 60,
                            width: 60,
                            child: Image.network(value.products[index].image!),
                          ),
                          title: Wrap(
                            children: [Text(value.products[index].title!)],
                          ),
                          subtitle: Text('${value.products[index].price!} \$'),
                        );
                      },
                    ),
                  ),
          );
        },
      ),
    );
  }
}
