import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/Models/cartmodel.dart';
import 'package:zommato_user_app/services/firestore_service.dart';
import '../../Models/allfoods.dart';

class CartController extends GetxController {
  final FirebaseFirestore instance = FirebaseFirestore.instance;
final FirestoreService Firestoreserviceobj = FirestoreService();
  RxList<Cartmodel> cartitems = <Cartmodel>[].obs;

  @override
  void onInit() {
    super.onInit();
    print("CartController onInit called");

    listenCart();
  }

  void listenCart() {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      instance
          .collection("User")
          .doc(uid)
          .collection('cart')
          .snapshots()
          .listen(
            (snapshot) {
              cartitems.value = snapshot.docs.map((data) {
                return Cartmodel.frommap(data.data());
              }).toList();
            },
            onError: (e) {
              Get.snackbar("error in fetch restaurant", e.toString());
            },
          );
    } catch (e) {
      Get.snackbar("error when fetch cart", e.toString());
    }
  }

  // void listenCart() {
  //   try {
  //     String uid = FirebaseAuth.instance.currentUser!.uid;
  //      firestore
  //         .collection("User")
  //         .doc(uid)
  //         .collection("cart")
  //         .snapshots()
  //         .listen((snapshot) async {
  //       List<Allfoods> temp = [];
  //
  //       for (var item in snapshot.docs) {
  //         String foodId = item["FoodId"];
  //
  //         QuerySnapshot foodSnapshot = await firestore
  //             .collection("AllFoods")
  //             .where("FoodId", isEqualTo: foodId)
  //             .get();
  //
  //         if (foodSnapshot.docs.isNotEmpty) {
  //           Allfoods food = Allfoods.frommap(
  //             foodSnapshot.docs.first.data()
  //             as Map<String, dynamic>,
  //             foodSnapshot.docs.first.id,
  //           );
  //
  //           food.quantity.value = item["quantity"];
  //
  //           temp.add(food);
  //         }
  //       }
  //
  //       cartitems.value = temp;
  //     });
  //    // Get.snackbar("Successfuly fetch category",'');
  //
  //   }
  //   catch(e){
  //     //Get.snackbar("error when fetch cart data", e.toString());
  //   }
  // }
  void updatecart(Cartmodel food) {
    if (food.quantity > 0) {
      if (!cartitems.contains(food)) {
        cartitems.add(food);
      }
    } else {
      cartitems.remove(food);
    }
    cartitems.refresh();
  }

  Future<void> uploadcart(Cartmodel food) async {
    try {
      await Firestoreserviceobj.uploadcartfromcart(food);
    } catch (e) {
      //Get.snackbar("Error when upload cart", e.toString());
    }
  }
}
