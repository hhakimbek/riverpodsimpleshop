import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodsimpleshop/data/providers.dart';
import 'package:riverpodsimpleshop/ui/cart/presentation/cart_page.dart';
import 'package:riverpodsimpleshop/ui/home/presentation/widgets/product_item.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(homeProvider);
    return Scaffold(
      appBar: AppBar(title: Text("App Bar")),
      body: GridView.builder(
        padding: EdgeInsets.all(20),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
          maxCrossAxisExtent: 200,
          mainAxisExtent: 230
        ),
        itemCount:  provider.products.length,
        itemBuilder: (context, index) {
          return ProductItem(model: provider.products[index]);
        },
      ),
      bottomNavigationBar: SafeArea(
        child: GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CartPage(),));
          },
          child: Container(
            height: 45,
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(10)
            ),
            child: Center(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Mahsulotlar",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                  SizedBox(width: 10,),
                  Text(ref.watch(cartProvider).carts.length.toString(),style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
                  Spacer(),
                  Icon(CupertinoIcons.chevron_compact_up,color: Colors.white,)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
