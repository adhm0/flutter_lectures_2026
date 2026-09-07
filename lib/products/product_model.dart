class ProductModel {
  int? id;
  String? title;
  String? description;
  num? price;
  String? image;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String,dynamic>json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      image: json['images'][0],
    );
  }
}
