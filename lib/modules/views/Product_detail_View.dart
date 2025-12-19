import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearning/modules/controllers/cart_controller.dart';
import 'package:getxlearning/modules/models/products_model.dart';
class ProductDetailView extends StatelessWidget {
  ProductDetailView({super.key});
  final ProductsModel products = Get.arguments;

  CartController cartController = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product details page"),
        actions: [
          IconButton(onPressed: (){
            Get.toNamed("/cart");
          }, icon: Icon(Icons.shopping_cart))
        ],

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(products.name, style: TextStyle(fontSize: 24),),
            Text("${products.price}", style: TextStyle(fontSize: 24),),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              cartController.addToCart(products);
              Get.snackbar("Added to cart", "${products.name} added to your cart");

            }, child: Text("Add to cart")),
          ],
        ),
      ),
    );
  }
}
