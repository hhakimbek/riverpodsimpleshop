import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodsimpleshop/data/providers.dart';
import 'package:riverpodsimpleshop/ui/cart/presentation/widgets/cart_item.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(cartProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Cart"),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: provider.carts.length,
        itemBuilder: (context, index) {
          return CartItem(model: provider.carts[index],);
        },
      ),
    );
  }
}
