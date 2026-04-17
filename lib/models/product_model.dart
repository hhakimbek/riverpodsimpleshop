class ProductModel {
  final int id;
  int? quantity;
  String? name;
  double? price;
  double? rating;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.rating
  });


}