import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/constants/colors.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.BackgroundPrimary,
      body: GestureDetector(
        onTap: () {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50),
              Text(
                "Midnight Cravings",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              ),
              SizedBox(height: 20),
              TextField(
                controller: controller.searchController,
                cursorColor: ColorsApp.Primary,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: InkWell(
                      onTap: (){
                        final user = FirebaseAuth.instance.currentUser;
                        if (user != null){
                          String id = user.uid;
                          print("current user id is  = ${id}");
                        }
                        else{
                          print("user not found or logged in");
                        }

                      },
                      child: Icon(Icons.menu)),
                  fillColor: ColorsApp.BackgroundSecondary,
                  filled: true,
                  hintText: "Search for foods or Restaurant",
                  hintStyle: TextStyle(color: Colors.grey.shade500),
                  enabledBorder: ShapedInputBorder(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(15),
                    ),
                    borderSide: BorderSide(
                      color: ColorsApp.BackgroundSecondary,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Whats on your mind ?",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: ColorsApp.secondary,
                ),
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 60,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          controller.getrestaurnats();
                          controller.selectedcategory.value = '';
                        },
                        child: Text(
                          "All",
                          style: TextStyle(color: ColorsApp.Primary),
                        ),
                      ),
                      SizedBox(width: 1),

                      Expanded(
                        child: Obx(() {
                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: controller.categorylist.length,
                            itemBuilder: (context, index) {
                              print(
                                "Index: $index, Selected: ${controller.selectedcategory.value}",
                              );
                              var data = controller.categorylist[index];
                              return InkWell(
                                onTap: () {
                                  controller.filterRestaurantByCategory(data["categoryid"],
                                  );
                                  controller.selectedcategory.value = data["name"];
                                  print("SELECTED CATEGORY====================: ${controller.selectedcategory.value}");
                                  print("SELECTED CATEGORY====================: ${data["name"]}");
                                  print("SELECTED CATEGORY====================: ${data["name"]==controller.selectedcategory.value}");
                                },

                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  child: Container(
                                    width: 70,
                                    decoration: BoxDecoration(
                                      color:
                                          controller.selectedcategory.value ==
                                              data["name"]
                                          ? ColorsApp.Primary
                                          : ColorsApp.BackgroundSecondary,
                                      borderRadius: BorderRadius.circular(15),
                                     // shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15),),
                                    ),
                                    child: Center(child: Text(data["name"],)),
                                  ),
                                ),
                              );
                            },
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              Text(
                "Popular Near You",
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              // SizedBox(height: 10),
             controller.isLoading.value ==true?Center(child: CircularProgressIndicator()):
              Expanded(
                child: Obx(
                  () => ListView.builder(
                    shrinkWrap: true,
                    itemCount: controller.restaurants.length,
                    itemBuilder: (context, index) {
                      var data = controller.restaurants[index];
                      return InkWell(
                        onTap: () {
                          Get.toNamed(
                            AppRoutes.REST,
                            arguments: {"restaurantId": data.restaurantId},
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            //color: ColorsApp.BackgroundSecondary,
                          ),
                          child: Card(
                            color: ColorsApp.BackgroundSecondary,
                            elevation: 6,
                            child: SizedBox(
                              child:
                                  //Text(
                                  //   "dataImage.network(data.restaurantimage,height:120,width:120,",
                                  // ),
                                  Padding(
                                    padding: const EdgeInsets.all(15),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          child: Image.network(
                                            data.restaurantimage,
                                            height: 120,
                                            width: 120,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 15,
                                          ),
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 0,
                                                ),
                                                child: Text(
                                                  data.restuaurantname,
                                                  style: TextStyle(
                                                    fontSize: 19,
                                                    fontWeight: FontWeight.w900,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 20,
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.timer_outlined,
                                                      color: ColorsApp.Primary,
                                                      size: 13,
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            left: 8.0,
                                                          ),
                                                      child: Text(
                                                        data.readytime,
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w300,
                                                          fontSize: 13,
                                                          color: ColorsApp
                                                              .secondary,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Text(
                                                "7 km",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: ColorsApp.secondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Spacer(),
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: ColorsApp.Primary,
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                left: 8,
                                                right: 8,
                                                top: 4,
                                                bottom: 4,
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(Icons.star, size: 14),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          left: 8.0,
                                                        ),
                                                    child: Text(
                                                      data.ratings.toString(),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  // () => ListView.builder(
                  //   shrinkWrap: true,
                  //   itemCount: controller.allFoods.length,
                  //   itemBuilder: (context, index) {
                  //     var data = controller.allFoods[index];
                  //     return Padding(
                  //       padding: const EdgeInsets.symmetric(vertical: 5),
                  //       child: Card(
                  //         color: ColorsApp.BackgroundPrimary,
                  //         elevation: 10,
                  //         child: Row(
                  //           children: [
                  //             ClipRRect(
                  //               borderRadius: BorderRadius.circular(15),
                  //               child: Image.network(
                  //                 data.imageUrl,
                  //                 height: 100,
                  //                 width: 100,
                  //                 fit: BoxFit.cover,
                  //               ),
                  //             ),
                  //             Expanded(
                  //               child: Padding(
                  //                 padding: const EdgeInsetsGeometry.only(
                  //                   left: 20,
                  //                 ),
                  //                 child: Column(
                  //                   mainAxisSize: MainAxisSize.min,
                  //                   crossAxisAlignment:
                  //                       CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text(
                  //                       data.Name,
                  //                       style: TextStyle(
                  //                         fontSize: 20,
                  //                         fontWeight: FontWeight.bold,
                  //                         color: Colors.white,
                  //                       ),
                  //                     ),
                  //                     SizedBox(
                  //                       width: double.infinity,
                  //                       child: Text(
                  //                         data.Description,
                  //                         maxLines: 2,
                  //                         overflow: TextOverflow.ellipsis,
                  //                         style: TextStyle(
                  //                           fontSize: 11,
                  //                           fontWeight: FontWeight.normal,
                  //                           color: ColorsApp.secondary,
                  //                         ),
                  //                       ),
                  //                     ),
                  //
                  //                     Row(
                  //                       children: [
                  //                         Text(
                  //                           "₹ ${data.Price}",
                  //                           style: TextStyle(
                  //                             fontSize: 15,
                  //                             fontWeight: FontWeight.normal,
                  //                             color: Colors.white,
                  //                           ),
                  //                         ),
                  //                         // SizedBox(width: 180,),
                  //                         Spacer(),
                  //                         Obx(
                  //                           () => data.quantity.value == 0
                  //                               ? InkWell(
                  //                                   onTap: () {
                  //                                     data.quantity.value = 1;
                  //                                     controller.updatecart(data);
                  //                                     controller.uploadcart(data);
                  //                                   },
                  //                                   child: Container(
                  //                                     decoration: BoxDecoration(
                  //                                       borderRadius:
                  //                                           BorderRadius.circular(
                  //                                             15,
                  //                                           ),
                  //                                       color: ColorsApp
                  //                                           .BackgroundSecondary,
                  //                                     ),
                  //                                     child:
                  //                                         //Text("ADD",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),)
                  //                                         Icon(
                  //                                           Icons.add,
                  //                                           size: 25,
                  //                                           color: Colors.white,
                  //                                         ),
                  //                                   ),
                  //                                 )
                  //                               : Container(
                  //                                   padding: const EdgeInsets.symmetric(
                  //                                         horizontal: 8,
                  //                                         vertical: 4,
                  //                                       ),
                  //                                   decoration: BoxDecoration(
                  //                                     borderRadius:
                  //                                         BorderRadius.circular(
                  //                                           10,
                  //                                         ),
                  //                                     color: ColorsApp.Primary,
                  //                                   ),
                  //                                   child: Row(
                  //                                     mainAxisSize: MainAxisSize.min,
                  //                                     children: [
                  //                                       InkWell(
                  //                                         onTap: () {
                  //                                           if (data.quantity.value > 1) {
                  //                                             data.quantity.value--;
                  //                                             controller.updatecart(data);
                  //                                             controller.uploadcart(data);
                  //                                           } else {
                  //                                             data.quantity.value = 0;
                  //                                             controller.updatecart(data);
                  //                                             controller.uploadcart(data);
                  //                                           }
                  //                                         },
                  //                                         child: Icon(
                  //                                           Icons.remove,
                  //                                         ),
                  //                                       ),
                  //                                       Padding(
                  //                                         padding:
                  //                                             EdgeInsetsGeometry.symmetric(
                  //                                               horizontal: 15,
                  //                                             ),
                  //                                         child: Text(
                  //                                           data.quantity.value
                  //                                               .toString(),
                  //                                           style: TextStyle(
                  //                                             fontSize: 20,
                  //                                           ),
                  //                                         ),
                  //                                       ),
                  //                                       InkWell(
                  //                                         onTap: () {
                  //                                           data.quantity.value++;
                  //                                           controller.updatecart(data);
                  //                                           controller.uploadcart(data);
                  //                                         },
                  //                                         child: Icon(
                  //                                           Icons.add,
                  //                                           color: Colors.white,
                  //                                         ),
                  //                                       ),
                  //                                     ],
                  //                                   ),
                  //                                 ),
                  //                         ),
                  //                       ],
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Obx(
        () => controller.cartitems.isEmpty
            ? SizedBox()
            : FloatingActionButton.extended(
                onPressed: () {
                  Get.toNamed(AppRoutes.CART);
                },
                backgroundColor: ColorsApp.Primary,
                icon: Icon(Icons.shopping_cart_outlined),
                label: Text("${controller.cartitems.length} items"),
              ),
      ),
    );
  }
}
