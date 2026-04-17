
import 'package:flutter/cupertino.dart';
import 'package:riverpodsimpleshop/models/cart_model.dart';
import 'package:riverpodsimpleshop/models/product_model.dart';

class CartProvider extends ChangeNotifier{
  List<CartModel> carts = [];


  void addToCart(ProductModel model) {
    final list = carts.where((element) => element.productId==model.id,).toList();
    if(list.isEmpty) {
      carts.add(CartModel(count: 1,productId: model.id));
    } else {
      carts = carts.map((e) {
        if (e.productId == model.id) {
          return CartModel(
            count: (e.count!) + 1,
            productId: e.productId,
          );
        }
        return e;
      },).toList();
    }
    notifyListeners();
  }

  void removeProduct(int id) {
    carts = carts.map((e) {
      if (e.productId == id) {
        return CartModel(
          count: (e.count!) - 1,
          productId: e.productId,
        );
      }
      return e;
    },).toList();
    carts.removeWhere((element) => element.count==0,);
    notifyListeners();
  }

  int syncCartCount(int id) {
    final list = carts.where((element) => element.productId==id,);
    if(list.isEmpty) return 0;
    return list.first.count??0;
  }

}