import 'package:get/get.dart';
import 'package:zommato_user_app/Module/profile/profile_controller.dart';
import 'package:zommato_user_app/Module/profilesetup/profilesetup_controller.dart';

class ProfilesetupBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProfilesetupController>(()=>ProfilesetupController());
  }
}