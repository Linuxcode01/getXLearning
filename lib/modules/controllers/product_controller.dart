import 'package:get/get.dart';
import 'package:getxlearning/modules/models/products_model.dart';
class ProductController  extends GetxController {
  var  products = <ProductsModel>[].obs;

  @override
  void onInit(){
    products.addAll([
      ProductsModel(name: "product1", price: 240.2),
      ProductsModel(name: "product2", price: 25.2),
      ProductsModel(name: "product3", price: 520.2),


    ]);
    super.onInit();
  }
}