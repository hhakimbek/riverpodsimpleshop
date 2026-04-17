import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpodsimpleshop/ui/cart/provider/cart_provider.dart';
import 'package:riverpodsimpleshop/ui/home/provider/home_provider.dart';

final homeProvider = ChangeNotifierProvider<HomeProvider>((ref)=>HomeProvider());
final cartProvider = ChangeNotifierProvider<CartProvider>((ref)=>CartProvider());