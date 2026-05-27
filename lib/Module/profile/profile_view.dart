import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/profile/profile_controller.dart';

class ProfileView extends GetView<ProfileController>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text("profile"),
    );
  }
}