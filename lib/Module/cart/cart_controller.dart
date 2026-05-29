import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import '../../Models/allfoods.dart';

class CartController extends GetxController {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  RxList<Allfoods> cartitems = <Allfoods>[].obs;

  @override
  void onInit() {
    super.onInit();
    listenCart();
  }

  void listenCart() {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      firestore
          .collection("User")
          .doc(uid)
          .collection("cart")
          .snapshots()
          .listen((snapshot) async {
        List<Allfoods> temp = [];

        for (var item in snapshot.docs) {
          String foodId = item["FoodId"];

          QuerySnapshot foodSnapshot = await firestore
              .collection("AllFoods")
              .where("FoodId", isEqualTo: foodId)
              .get();

          if (foodSnapshot.docs.isNotEmpty) {
            Allfoods food = Allfoods.frommap(
              foodSnapshot.docs.first.data()
              as Map<String, dynamic>,
              foodSnapshot.docs.first.id,
            );

            food.quantity.value = item["quantity"];

            temp.add(food);
          }
        }

        cartitems.value = temp;
      });
      Get.snackbar("Successfuly fetch category",'');
      print("listenCart called");

    }
    catch(e){
      Get.snackbar("error when fetch cart data", e.toString());
      print("listenCart called with error");



































































































































































    }
  }
}