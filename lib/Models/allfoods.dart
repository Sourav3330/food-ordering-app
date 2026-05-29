import 'package:get/get_rx/src/rx_types/rx_types.dart';

class Allfoods {

  String CategoryId;
  String FoodId;
  String Name;
  String Description;
  String imageUrl;
  bool isAvailable;
  num Price;
  String restaurantid;
  RxInt quantity = 0.obs;

  Allfoods({required this.CategoryId,

    required this.Name,
    required this.FoodId,
    required this.Description,
    required this.imageUrl,
    required this.isAvailable,
    required this.Price,
    required this.restaurantid
});

  factory Allfoods.frommap(Map<String,dynamic> data,String docid){
    return Allfoods(
        FoodId: docid,
        CategoryId: data["categoryId"],
        Name: data["name"],
        Description: data["description"],
        imageUrl: data["imageUrl"],
        isAvailable: data["isAvailable"],
        Price: data["price"],
        restaurantid: data["restaurantId"]);
  }
}