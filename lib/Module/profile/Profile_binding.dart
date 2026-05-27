import 'package:get/get.dart';
import 'package:zommato_user_app/Module/profile/profile_controller.dart';

class ProfileBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(()=>ProfileController());
  }
}