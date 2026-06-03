import 'dart:core';

class Cartmodel {

  String foodId;
  String foodname;
  String imageUrl;
  num price;
  num quantity;
  String restaurantId;
String Description;

  Cartmodel({
    required this.foodId,
    required this.foodname,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    required this.restaurantId,
    required this.Description,

  });

  factory Cartmodel.frommap(Map<String,dynamic>map){
    return Cartmodel(
        foodId: map["foodId"],
        foodname:map["foodname"],
        imageUrl: map["imageUrl"],
        price:map["price"],
        quantity: map["quantity"],
        restaurantId: map["restaurantId"],
        Description:map["description"]
    );
  }

}