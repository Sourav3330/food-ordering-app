import 'package:get/get.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'package:zommato_user_app/services/auth_service.dart';

class ProfileController extends GetxController {
  final authobj = AuthService();
  Future<void> logout() async {
    await authobj.logout();
    Get.offAllNamed(AppRoutes.SIGNUP);
  }
}
