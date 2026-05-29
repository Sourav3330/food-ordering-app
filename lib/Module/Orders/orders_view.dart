import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/colors.dart';

class OrdersView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.BackgroundPrimary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            alignment: AlignmentGeometry.topCenter,
            children: [
              Container(
                height: 450,
                decoration: BoxDecoration(),
                child: Image.asset(
                  "Assets/Images/cart_screen_top_image.jpg",
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                height: 450,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 1),
                      Colors.transparent,
                      ColorsApp.BackgroundPrimary.withValues(alpha: 0.7),
                      ColorsApp.BackgroundPrimary.withValues(alpha: 1.0),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.0, 0.4, 0.6, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 300,
                bottom:5,
                left:5 ,
                right:5 ,
                child: Card(
                  color: ColorsApp.BackgroundSecondary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(15),
                  ),
                  child: SizedBox(height: 200, width: 400),
                ),
              ),
            ],
          ),
        ],
      ),);
  }
}
