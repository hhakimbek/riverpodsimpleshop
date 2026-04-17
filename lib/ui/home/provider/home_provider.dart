import 'package:flutter/cupertino.dart';
import 'package:riverpodsimpleshop/models/product_model.dart';

class HomeProvider extends ChangeNotifier {
  final products = <ProductModel>[
    ProductModel(id: 1, name: "iPhone 13", price: 900.0, rating: 4.8),
    ProductModel(id: 2, name: "Samsung Galaxy S21", price: 850.0, rating: 4.6),
    ProductModel(id: 3, name: "MacBook Pro M1", price: 1500.0, rating: 4.9),
    ProductModel(id: 4, name: "Dell XPS 13", price: 1200.0, rating: 4.7),
    ProductModel(id: 5, name: "AirPods Pro", price: 250.0, rating: 4.5),
    ProductModel(id: 6, name: "Sony WH-1000XM4", price: 300.0, rating: 4.8),
    ProductModel(id: 7, name: "iPad Air", price: 700.0, rating: 4.7),
    ProductModel(id: 8, name: "Apple Watch Series 7", price: 400.0, rating: 4.6),
    ProductModel(id: 9, name: "Asus ROG Laptop", price: 1800.0, rating: 4.9),
    ProductModel(id: 10, name: "HP Pavilion", price: 650.0, rating: 4.4),
  ];

  ProductModel syncItem(int id) {
    return products.where((element) => element.id==id,).first;
  }

}