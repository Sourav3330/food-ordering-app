import 'dart:core';

class Restaurants {

  String email;
  String ownername;
  String ownerId;
  String restaurantId;
  num phone;
  num ratings;
  String readytime;
  String restaurantimage;
  String restuaurantname;

  Restaurants({
    required this.email,
    required this.ownername,
    required this.ownerId,
    required this.restaurantId,
    required this.phone,
    required this.ratings,
    required this.readytime,
    required this.restaurantimage,
    required this.restuaurantname,
});

  factory Restaurants.frommap(Map<String,dynamic>map,String id){
    return Restaurants(email: map["email"],
        ownername:map["ownername"],
        ownerId: map["ownerId"],
        restaurantId:map ["restaurantId"],
        phone: map["phone"],
        ratings: map["ratings"],
        readytime:map ["readytime"],
        restaurantimage: map["restaurantimage"],
        restuaurantname:map ["restuaurantname"]
    );
  }

}