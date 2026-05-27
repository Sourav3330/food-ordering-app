import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/navigation/navigation_controller.dart';
import 'package:zommato_user_app/constants/colors.dart';

class NavigationView extends GetView<NavigationController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.index.value,
          children: controller.pages,
        ),
      ),
      bottomNavigationBar: Obx(()=>
        BottomNavigationBar(
            currentIndex: controller.index.value,
            onTap: (index){
              controller.index.value = index;
            },
               backgroundColor: ColorsApp.Primary,
               showUnselectedLabels: true,
            showSelectedLabels: true,
            selectedItemColor: ColorsApp.Primary,
            unselectedItemColor: ColorsApp.secondary,
            items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "home"),
          BottomNavigationBarItem(icon: Icon(Icons.card_travel),label: "orders"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined),label: "cart"),
          BottomNavigationBarItem(icon: Icon(Icons.home_filled),label: "profile"),
        ]),
      ),
    );
  }
}
