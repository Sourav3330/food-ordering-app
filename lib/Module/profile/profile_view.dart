import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/profile/profile_controller.dart';
import 'package:zommato_user_app/routes/app_routes.dart';

class ProfileView extends GetView<ProfileController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        actions: [
          PopupMenuButton(
            onSelected: (value) {
              if (value == "logout") {
                controller.logout();
              }
              if (value == "Setup") {
                Get.toNamed(AppRoutes.PROFILE);
              }
            },
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(value: "logout", child: Text("logout")),PopupMenuItem(value: "Setup", child: Text("Setup Profile")),];
            },
          ),
        ],
      ),
      body: Column(),
    );
  }
}
