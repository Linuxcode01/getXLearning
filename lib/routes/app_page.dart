
import 'package:get/get.dart';
import 'package:getxlearning/modules/views/Product_detail_View.dart';
import 'package:getxlearning/modules/views/Product_view.dart';

import '../modules/views/cart_view.dart';
part 'app_routes.dart';


class AppPages {
  static final routes = [
    GetPage(name: Routes.PRODUCT, page: ()=> ProductView()),
    GetPage(name: Routes.PRODUCT_DETAILS, page:() => ProductDetailView()),
    GetPage(name: Routes.CART, page: () => CartView()),
  ];
}