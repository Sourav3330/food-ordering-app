import 'package:get/get.dart';
import 'package:zommato_user_app/Module/Orders/orders_controller.dart';
import 'package:zommato_user_app/Module/cart/cart_controller.dart';
import 'package:zommato_user_app/Module/home/home_controller.dart';
import 'package:zommato_user_app/Module/navigation/navigation_controller.dart';
import 'package:zommato_user_app/Module/profile/profile_controller.dart';

class NavigationBinding extends Bindings{
  @override
  void dependencies() {
    //Get.put(NavigationController(), permanent: true);
    Get.lazyPut<NavigationController>(()=>NavigationController());
    Get.lazyPut<OrdersController>(()=>OrdersController());
    Get.lazyPut<ProfileController>(()=>ProfileController());
    Get.lazyPut<CartController>(()=>CartController());
    Get.lazyPut<HomeController>(()=>HomeController());
  }
}