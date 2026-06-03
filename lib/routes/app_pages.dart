import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/Restaurant/restaurant_binding.dart';
import 'package:zommato_user_app/Module/Restaurant/restaurant_view.dart';
import 'package:zommato_user_app/Module/cart/cart_binding.dart';
import 'package:zommato_user_app/Module/cart/cart_view.dart';
import 'package:zommato_user_app/Module/navigation/navigation_binding.dart';
import 'package:zommato_user_app/Module/navigation/navigation_view.dart';
import 'package:zommato_user_app/Module/profile/Profile_binding.dart';
import 'package:zommato_user_app/Module/profile/profile_view.dart';
import 'package:zommato_user_app/Module/profilesetup/profilesetup_binding.dart';
import 'package:zommato_user_app/Module/profilesetup/profilesetup_view.dart';
import '../Module/Orders/orders_binding.dart';
import '../Module/Orders/orders_view.dart';
import '../Module/authentication/signup_binding.dart';
import '../Module/authentication/signup_view.dart';
import '../Module/home/home_binding.dart';
import '../Module/home/home_view.dart';
import 'app_routes.dart';


class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SIGNUP,
      page: () => SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.ORDER,
      page: () => OrdersView(),
      binding: OrdersBinding(),
    ),
 GetPage(
      name: AppRoutes.NAVI,
      page: () => NavigationView(),
      binding: NavigationBinding(),
    ),
    GetPage(
      name: AppRoutes.ORDER,
      page: () => OrdersView(),
      binding: OrdersBinding(),
    ),
    GetPage(
      name: AppRoutes.CART,
      page: () => CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: AppRoutes.REST,
      page: () => RestaurantView(),
      binding: RestaurantBinding(),
    ),
 GetPage(
      name: AppRoutes.PROFILE,
      page: () => ProfilesetupView(),
      binding: ProfilesetupBinding(),
    ),

  ];
}
