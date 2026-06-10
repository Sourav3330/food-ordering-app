import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/Models/cartmodel.dart';
import 'package:zommato_user_app/Module/navigation/navigation_controller.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'package:zommato_user_app/services/firestore_service.dart';
import '../../Models/allfoods.dart';

class CartController extends GetxController {
  final FirebaseFirestore instance = FirebaseFirestore.instance;
  final FirestoreService firestoreserviceobj = FirestoreService();
  RxList<Cartmodel> cartitems = <Cartmodel>[].obs;
  RxString address = ''.obs;
  RxString estimatedtime = ''.obs;
  RxDouble totalamount = 0.0.obs;
  final user = FirebaseAuth.instance.currentUser!;
  late String uid = user.uid;
  RxBool isloading = false.obs;
  final nav= Get.find<NavigationController>();
  @override
  void onInit() {
    super.onInit();
    getaddress();
    listenCart();
    print("CART USING NAV cart ==============================================================================================================================: ${nav.hashCode}");
  }

  Future<void>placeorder()async{
    try{
      isloading.value=true;
      if(cartitems.isNotEmpty) {
        DocumentSnapshot snapshot = await firestoreserviceobj.instance
            .collection('User').doc(uid).get();
        String phonenumber = snapshot['ph_no'];
        String username = snapshot['user_name'];
        await firestoreserviceobj.addorder(
            phonenumber, cartitems.first.restaurantId, totalamount.value,
            cartitems.length, address.value,cartitems,username);
        Get.snackbar("Order Placed", "ThankYou");
        //cartitems.clear();
        totalamount.value = 0;
        //deletecartfromfirestore();
      }
      else{
        Get.snackbar("Cart is empty", "Please add items");
      }
      Get.toNamed(AppRoutes.NAVI);

    }
    catch(e){
      Get.snackbar("Error when place order", e.toString());
    }
    finally{

      isloading.value=false;
    }
  }
  void calculateTotal(){
    double totalprice = 0;
    if (cartitems.isNotEmpty) {
      for (var item in cartitems) {
        var total = item.price * item.quantity;
        totalprice += total;
        totalamount.value = totalprice;
      }
    }
    else{
      totalprice=0;
      totalamount.value = totalprice;
    }
  }
Future<void>deletecartfromfirestore()async{
    try{
      if(cartitems.isEmpty){
        await firestoreserviceobj.deletecartfromfirestore();
      }
    }
    catch(e){
      Get.snackbar("error when delete cart", e.toString());
    }
}

  void listenCart() {
    try {
      getaddress();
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

              if (cartitems.isNotEmpty) {
                getestimatetime();
                calculateTotal();
              }
              calculateTotal();
            },
            onError: (e) {
              Get.snackbar("error in fetch restaurant", e.toString());
            },
          );
    } catch (e) {
      Get.snackbar("error when fetch cart", e.toString());
    }
  }

  Future<void> getaddress() async {
    try {
      DocumentSnapshot snapshot = await firestoreserviceobj.getaddress();
      address.value = snapshot["Address"];
      print("address fetched   =====  ${address.value}");
    } catch (e) {
      Get.snackbar("Error when fetch address", e.toString());
    }
  }

  Future<void> getestimatetime() async {
    if (cartitems.isEmpty) {
      return;
    }
    Cartmodel cartitem = cartitems.first;
    String resid = cartitem.restaurantId;
    DocumentSnapshot snapshot = await firestoreserviceobj.getestimatetime(
      resid,
    );
    estimatedtime.value = snapshot['readytime'];
  }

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
      await firestoreserviceobj.uploadcartfromcart(food);
    } catch (e) {
      //Get.snackbar("Error when upload cart", e.toString());
    }
  }
}
