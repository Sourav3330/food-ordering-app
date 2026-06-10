import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/Orders/orders_view.dart';
import 'package:zommato_user_app/Module/cart/cart_view.dart';
import 'package:zommato_user_app/Module/home/home_view.dart';
import 'package:zommato_user_app/Module/profile/profile_view.dart';

class NavigationController extends GetxController{
  NavigationController() {
    print("NAV CREATEDfrom navigation ==========================================================================================================: $hashCode");
  }

 final List<Widget> pages =  [
   HomeView(),
   OrdersView(),
   CartView(),
   ProfileView(),
 ];
 RxInt index = 0.obs;

}