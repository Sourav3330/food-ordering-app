import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/cart/cart_controller.dart';

class CartView extends GetView<CartController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Text("cart"),)

    );
  }
}