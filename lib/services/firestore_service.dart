import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class FirestoreService {
  FirebaseFirestore instance = FirebaseFirestore.instance;

  Future<void> adduser(
    String uid,
    String name,
    String email,
    String phone,
    String address,
  ) async {
    try {
      await instance.collection("User").doc(uid).set({
        "role": "user",
        "uid": uid,
        "user_name": name,
        "email": email,
        "ph_no.": phone,
        "Address": address,
      });
      Get.snackbar("user added to db", "");
    } catch (e) {
      Get.snackbar("problem when add user", e.toString());
    }
  }

  Stream<QuerySnapshot> getallfoods() {
    var food = instance.collection("FoodItems").snapshots();
    return food;
  }

  Future<QuerySnapshot> getcategories() async {
    return await instance.collection("Categories").get();
  }

  Future<QuerySnapshot> filtercategory(String value) async {
    return await instance
        .collection("FoodItems")
        .where("categoryId", isEqualTo: value)
        .get();
  }

  Future<QuerySnapshot> serachFunction(String value) async {
    return await instance
        .collection("FoodItems")
        .where("name", isGreaterThanOrEqualTo: value)
        .where("name", isLessThanOrEqualTo: value)
        .get();
  }
}
