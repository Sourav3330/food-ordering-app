import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/constants/colors.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'package:zommato_user_app/services/auth_service.dart';
import 'package:zommato_user_app/services/firestore_service.dart';

class SignupController extends GetxController {
  final AuthService authobj = AuthService();
  final FirestoreService firestoreobj = FirestoreService();
  TextEditingController email = TextEditingController();
  TextEditingController paas = TextEditingController();
  TextEditingController UserName = TextEditingController();
  TextEditingController Phone = TextEditingController();
  TextEditingController address = TextEditingController();
  RxBool islogin = true.obs;
   RxBool isloading=false.obs;
  final loginformKey = GlobalKey<FormState>();
  final signupformKey = GlobalKey<FormState>();
  Future<void> login() async {
    try {
      await authobj.login(email.text, paas.text);
     // Get.snackbar("successful", '');
      Get.offAllNamed(AppRoutes.HOME);
    } catch (e) {
    //  Get.snackbar("error", e.toString());
    }
  }
  Future<void> signup() async {
    try {
      isloading.value=true;
      UserCredential usercredential = await authobj.signup(
        email.text,
        paas.text,
      );
      String uid = usercredential.user!.uid;
     Get.snackbar(
        "Usercreated",
        '',
        backgroundColor: ColorsApp.Primary,
        duration: Duration(seconds: 1),
      );
      firestoreobj.adduser(uid, UserName.text, email.text,Phone.text,address.text);
     // Get.snackbar("Sucessfull", "user added");
      Get.offAllNamed(AppRoutes.HOME);
    } catch (e) {
      print("SIGNUP ERROR: $e");
      Get.snackbar("Error", "problem when signup");
    }
    finally{
      isloading.value=false;
    }
  }
  Future<void>testsignup()async{
    try {
       await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.text, password: paas.text);
      Get.offAllNamed(AppRoutes.HOME);
    }
    catch(e){
      Get.snackbar("error in signup", e.toString());
    }
  }

  void authsignup() {
    islogin.value = !islogin.value;
  }
}
