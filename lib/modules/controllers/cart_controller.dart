import 'package:get/get.dart';
import 'package:getxlearning/modules/models/products_model.dart';

class CartController extends GetxController {
  var cartItem = <ProductsModel>[].obs;
  var totalAmount = 0.0.obs;

  void addToCart(ProductsModel product) {
    cartItem.add(product);
    calculateTotal();
  }

  void removeFromCart(ProductsModel product) {
    cartItem.remove(product);
    calculateTotal();
  }

  void calculateTotal() {
    totalAmount.value = cartItem.fold(0, (sum, item) => sum + item.price);
  }
}
