import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/Models/allfoods.dart';
import 'package:zommato_user_app/Models/restaurants.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'package:zommato_user_app/services/auth_service.dart';
import 'package:zommato_user_app/services/firestore_service.dart';

import '../../routes/app_routes.dart';
import '../../services/auth_service.dart';

class HomeController extends GetxController {
  TextEditingController searchController = TextEditingController();
  final AuthService auathobj = AuthService();
  final FirestoreService firestoreobj = FirestoreService();
  RxList<Map<String, dynamic>> categorylist = <Map<String, dynamic>>[].obs;
  RxInt index = 0.obs;
  RxList<Allfoods> allFoods = <Allfoods>[].obs;
  RxBool Addbutton = true.obs;
  RxList<Allfoods> cartitems = <Allfoods>[].obs;
  RxList<Restaurants> restaurants = <Restaurants>[].obs;
  RxString selectedcategory = "".obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    //getAllFoods();
    getrestaurnats();
  gethomecategories();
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
      //Get.snackbar("problem when logout", e.toString());
    }
  }

  // void getAllFoods(String Restaurantid) {
  //   firestoreobj.getallRestaurantfoods(Restaurantid).listen(
  //     (snapshot) {
  //       allFoods.value = snapshot.docs.map((data) {
  //         return Allfoods.frommap(data.data() as Map<String, dynamic>, data.id);
  //       }).toList();
  //     },
  //     onError: (e) {
  //       //Get.snackbar("error when fetch foods", e.toString());
  //     },
  //   );
  // }

  void getrestaurnats() {
    try {
      var snapshot = firestoreobj.getallrestaurant().listen(
            (snapshot) {
             // print("Documents found: ${snapshot.docs.length}");
          restaurants.value = snapshot.docs.map((value) {
            return Restaurants.frommap(
              value.data() as Map<String, dynamic>,
              value.id,
            );
          }).toList();
            //  print("Restaurants list size: ${restaurants.length}");

            },
        onError: (e) {
          Get.snackbar("error in fetch restaurant", e.toString());
          //print("Erorrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr");

        },
      );
  //Get.snackbar("successful", "fetched restaurants");

    }
    catch(e){
     // Get.snackbar("erorr in fetch restaurant", e.toString(),duration: Duration(seconds: 10));
    }
  }
  Future<void>filterRestaurantByCategory(String value) async {
    try {
      isLoading.value = true;
      //final getcategoryid = await firestoreobj.instance.collection("Categories").where("name",isEqualTo: value).get("")
      print("Searching category: $value");
      QuerySnapshot result = await firestoreobj.FilterRestaurantByCategory(value);
      print("Restaurants found: ${result.docs.length}");
      restaurants.assignAll(
        result.docs.map((value) {
          return Restaurants.frommap(
            value.data() as Map<String, dynamic>,
            value.id,
          );
        }).toList(),
      );
      // Get.snackbar("sucess","${value} filtered");
    } catch (e) {
       Get.snackbar("error when filter", e.toString());
    }
    finally{
      isLoading.value = false;
    }
  }

  Future<void> gethomecategories() async {
    try {
      QuerySnapshot result = await firestoreobj.gethomecategories();
      categorylist.value = result.docs.map((value) {
        return value.data() as Map<String, dynamic>;
      }).toList();
      //Get.snackbar("Success", "category fetched");
    } catch (e) {
      //Get.snackbar("error when fetch category", e.toString());
    }
  }



  Future<void> Search() async {
    try {
      //final getcategoryid = await firestoreobj.instance.collection("Categories").where("name",isEqualTo: value).get("")
      QuerySnapshot result = await firestoreobj.serachFunction(
        searchController.text,
      );
      allFoods.assignAll(
        result.docs.map((value) {
          return Allfoods.frommap(
            value.data() as Map<String, dynamic>,
            value.id,
          );
        }).toList(),
      );
     // Get.snackbar("sucess", " filtered");
    } catch (e) {
     // Get.snackbar("error when filter", e.toString());
    }
  }

  void updatecart(Allfoods food) {
    if (food.quantity.value > 0) {
      if (!cartitems.contains(food)) {
        cartitems.add(food);
      }
    } else {
      cartitems.remove(food);
    }
    cartitems.refresh();
  }

  double calculatetotalprice(RxList<Allfoods> cartitems) {
    double total = 0;
    for (var items in cartitems) {
      total += items.Price * items.quantity.value;
    }
    return total;
  }

  List<Map<String, dynamic>> cartObjectToJson() {
    return cartitems.map((item) {
      return {"FoodId": item.FoodId, "quantity": item.quantity.value};
    }).toList();
  }

  Future<void> uploadcart(Allfoods food) async {
    try {
      await firestoreobj.uploadcart(food);
    } catch (e) {
      //Get.snackbar("Error when upload cart", e.toString());
    }
  }
}
