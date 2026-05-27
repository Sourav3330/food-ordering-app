import 'package:get/get.dart';
import 'package:zommato_user_app/Module/authentication/signup_controller.dart';

class SignupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignupController>(()=>SignupController());
  }
}