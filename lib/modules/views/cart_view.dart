import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearning/modules/controllers/cart_controller.dart';

class CartView extends StatelessWidget {
  CartView({super.key});
  CartController cartController = Get.put(CartController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("cart")),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              return ListView.builder(
                itemCount: cartController.cartItem.length,
                itemBuilder: (context, index) {
                  final item = cartController.cartItem[index];
                  ListTile(
                    title: Text(item.name),
                    subtitle: Text(item.price.toString()),
                    trailing: IconButton(
                      onPressed: () {
                        cartController.removeFromCart(item);
                      },
                      icon: Icon(Icons.remove_circle_outline),
                    ),
                  );
                  return null;
                },
              );
            }),
          ),
          Obx((){
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Total : \$${cartController.totalAmount.value.toStringAsFixed(2)}',
                style: TextStyle(fontSize: 24),

              ),
            );
          })
        ],
      ),
    );
  }
}
