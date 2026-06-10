import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/Models/allfoods.dart';
import 'package:zommato_user_app/Models/cartmodel.dart';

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
        "ph_no": phone,
        "Address": address,
      });
      Get.snackbar("user added to db", "");
    } catch (e) {
      Get.snackbar("problem when add user", e.toString());
    }
  }

  Stream<QuerySnapshot> getallRestaurantfoods(String RestaurantId) {
    var food = instance.collection("FoodItems").where("restaurantId",isEqualTo: RestaurantId).snapshots();
    return food;
  }
  Stream<QuerySnapshot>getallrestaurant(){
    return instance.collection("Restaurants").snapshots();
  }

  Future<QuerySnapshot> getcategories(String restaurantId) async {
    return await instance.collection("Categories").where("restaurantId",isEqualTo: restaurantId).get();
  }

  Future<QuerySnapshot> gethomecategories() async {
    return await instance.collection("Categories").get();
  }


  Future<QuerySnapshot>filterrestaurantfoods(String CateId)async{
    return
    await instance.collection("FoodItems").where("categoryId",isEqualTo: CateId).get();
  }

  Future<QuerySnapshot> FilterRestaurantByCategory(String value) async {
    QuerySnapshot<Map<String, dynamic>> categorysnapshot =  await instance.collection("Categories")
        .where("categoryid", isEqualTo: value).get();
    if (categorysnapshot.docs.isEmpty) {
      throw Exception("Category not found");
    }
    final restaurantid = categorysnapshot.docs.first["restaurantId"];

    return await instance.collection("Restaurants").where("ownerUid",isEqualTo: restaurantid).get();
  }

  Future<QuerySnapshot> serachFunction(String value) async {
    return await instance
        .collection("FoodItems")
        .where("name", isGreaterThanOrEqualTo: value)
        .where("name", isLessThanOrEqualTo: value)
        .get();
  }

  Future<void> uploadcart(Allfoods food) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    final ref = instance
        .collection("User")
        .doc(uid)
        .collection("cart")
        .doc(food.FoodId);
    if (food.quantity.value > 0) {
      await ref.set({
        "foodId": food.FoodId,
        "foodname":food.Name,
        "price":food.Price,
        "imageUrl":food.imageUrl,
        "restaurantId":food.restaurantid,
        "quantity": food.quantity.value,
        "description":food.Description
      });
    } else {

      await ref.delete();
    }
  }
  Future<void> uploadcartfromcart(Cartmodel food) async {
    String uid = FirebaseAuth.instance.currentUser!.uid;
    final ref = instance
        .collection("User")
        .doc(uid)
        .collection("cart")
        .doc(food.foodId);
    if (food.quantity > 0) {
      await ref.set({
        "foodId": food.foodId,
        "foodname":food.foodname,
        "price":food.price,
        "imageUrl":food.imageUrl,
        "restaurantId":food.restaurantId,
        "quantity": food.quantity,
        "description":food.Description
      });
    } else {

      await ref.delete();
    }
  }

  Stream<QuerySnapshot>getcart(){
    String  uid = FirebaseAuth.instance.currentUser!.uid;
    return
     instance.collection("User").doc(uid).collection("cart").snapshots();
  }
  Future<DocumentSnapshot>getaddress()async{
    String uid = FirebaseAuth.instance.currentUser!.uid;
    return
      await instance.collection("User").doc(uid).get();
  }

  Future<DocumentSnapshot>getestimatetime(String ResId)async{
    return await instance.collection("Restaurants").doc(ResId).get();
  }


  Future <void>addorder(String userPhone,String restaurantId,double totalAmount,int itemCount,String deliveryAddress,List<Cartmodel>cartItems,String username)async{
    String uid = FirebaseAuth.instance.currentUser!.uid;
    DocumentReference ref =  instance.collection("orders").doc();
   await ref.set({
      "orderId":ref.id,
      "userId":uid,
      'userPhone':userPhone,
      "restaurantId":restaurantId,
      'totalAmount':totalAmount,
      'itemCount':itemCount,
      "status":"pending",
      "createdAt":Timestamp.now(),
      "deliveryAddress":deliveryAddress,
     "user_name":username,
    });

    for(var item in cartItems) {
    await ref.collection("items").doc(item.foodId).set({
        'foodId':item.foodId,
        'foodName':item.foodname,
        'price':item.price,
        'quantity':item.quantity,
        'restaurantId':item.restaurantId,
        'imgUrl':item.imageUrl,
        "description":item.Description,
      });
    }
  }

Future<void>deletecartfromfirestore()async{
  String uid = FirebaseAuth.instance.currentUser!.uid;
    QuerySnapshot snapshot = await instance.collection("User").doc(uid).collection('cart').get();
    for (var docs in snapshot.docs){
      await docs.reference.delete();
    }

}
}
