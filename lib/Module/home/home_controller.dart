import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Modals/allfoods.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'package:zommato_user_app/services/auth_service.dart';
import 'package:zommato_user_app/services/firestore_service.dart';

import '../../routes/app_routes.dart';
import '../../services/auth_service.dart';

class HomeController extends GetxController {
  TextEditingController searchController =  TextEditingController();
  final AuthService auathobj = AuthService();
  final FirestoreService firestoreobj = FirestoreService();
  RxList<Map<String,dynamic>>categorylist= <Map<String,dynamic>>[].obs;
  RxInt index = 0.obs;
  RxList<Allfoods> allFoods = <Allfoods>[].obs;
  RxBool Addbutton = true.obs;
  RxList<Allfoods>cartitems = <Allfoods>[].obs;


  @override
  void onInit() {
    super.onInit();
    getAllFoods();
    getcategories();
  }

  void changeindex(int i) {
    index.value = i;
  }

  Future<void> logout() async {
    try {
      await auathobj.logout();
      Get.offAllNamed(AppRoutes.SIGNUP);
      //Get.snackbar("logged out","",backgroundColor:Colors.white);
    } catch (e) {
      Get.snackbar("problem when logout", e.toString());
    }
  }

  void getAllFoods() {
    firestoreobj.getallfoods().listen(
      (snapshot) {
        allFoods.value = snapshot.docs.map((data) {
          return Allfoods.frommap(data.data() as Map<String, dynamic>, data.id);
        }).toList();
      },
      onError: (e) {
        //Get.snackbar("error when fetch foods", e.toString());
      },
    );
  }

  Future<void>getcategories()async{
    try {
      QuerySnapshot result = await firestoreobj.getcategories();
      categorylist.value = result.docs.map((value) {
        return value.data() as Map<String,dynamic>;
      }).toList();
      //Get.snackbar("Success", "category fetched");
    }
    catch(e){
      //Get.snackbar("error when fetch category", e.toString());
    }
  }
  
  Future<void>filterCategory(String value)async{
    try{
      //final getcategoryid = await firestoreobj.instance.collection("Categories").where("name",isEqualTo: value).get("")
      QuerySnapshot result = await firestoreobj.filtercategory(value);
      allFoods.assignAll(result.docs.map((value){
        return Allfoods.frommap(value.data() as Map<String,dynamic>, value.id);
      }).toList());
     // Get.snackbar("sucess","${value} filtered");
    }catch(e){
      Get.snackbar("error when filter", e.toString());
    }
  }
  Future<void>Search()async{
    try{
      //final getcategoryid = await firestoreobj.instance.collection("Categories").where("name",isEqualTo: value).get("")
      QuerySnapshot result = await firestoreobj.serachFunction(searchController.text);
      allFoods.assignAll(result.docs.map((value){
        return Allfoods.frommap(value.data() as Map<String,dynamic>, value.id);
      }).toList());
      Get.snackbar("sucess"," filtered");
    }catch(e){
      Get.snackbar("error when filter", e.toString());
    }
  }

  void updatecart(Allfoods food){
    if (food.quantity.value>0) {
      if (!cartitems.contains(food)) {
        cartitems.add(food);
      }
    }
    else{
      cartitems.remove(food);
    }
      cartitems.refresh();
    }


  double calculatetotalprice(RxList<Allfoods> cartitems){
    double total = 0;
    for(var items in cartitems){
       total += items.Price*items.quantity.value;
    }
    return total;

  }
}