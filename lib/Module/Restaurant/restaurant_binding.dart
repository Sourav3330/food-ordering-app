import 'package:get/get.dart';
import 'package:zommato_user_app/Module/Restaurant/restaurant_controller.dart';

class RestaurantBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<RestaurantController>(()=>RestaurantController());
  }
}