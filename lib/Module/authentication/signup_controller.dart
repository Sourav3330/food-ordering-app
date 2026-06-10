import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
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
   RxBool loginloading=false.obs;
   RxBool signuploading=false.obs;
  final loginformKey = GlobalKey<FormState>();
  final signupformKey = GlobalKey<FormState>();
  Future<void> login() async {
    try {
      loginloading.value = true;
      await authobj.login(email.text, paas.text);
     // Get.snackbar("successful", '');

      String uid = FirebaseAuth.instance.currentUser!.uid;
      final doc = await firestoreobj.instance.collection("User").doc(uid).get();
      if(!doc.exists){
        Get.toNamed(AppRoutes.PROFILE);
      }
      else{
        Get.offAllNamed(AppRoutes.NAVI);
      }
     // Get.offAllNamed(AppRoutes.NAVI);
    } catch (e) {
    //  Get.snackbar("error", e.toString());
    }
    finally{
      loginloading.value=false;
    }
  }
  Future<void> signup() async {
    try {
      signuploading.value = true;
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
      Get.offAllNamed(AppRoutes.NAVI);
    } catch (e) {
      print("SIGNUP ERROR: $e");
      Get.snackbar("Error", "problem when signup");
    }
    finally{
      signuploading.value=false;
    }
  }
  Future<void>testsignup()async{
    try {
       await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email.text, password: paas.text);
      Get.offAllNamed(AppRoutes.NAVI);
    }
    catch(e){
      Get.snackbar("error in signup", e.toString());
    }
  }

  void authsignup() {
    islogin.value = !islogin.value;
  }
}
