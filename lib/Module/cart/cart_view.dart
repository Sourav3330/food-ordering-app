import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:zommato_user_app/Module/cart/cart_controller.dart';
import 'package:zommato_user_app/constants/colors.dart';
import 'package:zommato_user_app/constants/widgets/authbutton.dart';
import 'package:zommato_user_app/routes/app_routes.dart';

class CartView extends GetView<CartController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.BackgroundPrimary,
      appBar: AppBar(
        backgroundColor: ColorsApp.BackgroundPrimary,
        title: Text(
          "Checkout",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Your Order",
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 19),
              ),

              SizedBox(
                //height: 500,
                child: Obx(
                  () => Expanded(
                    child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: controller.cartitems.length,
                      itemBuilder: (context, index) {
                        var data = controller.cartitems[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: SizedBox(
                            height: 150,
                            width: double.infinity,
                            child: Card(
                              color: ColorsApp.BackgroundSecondary,
                              elevation: 6,
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Image.network(
                                        data.imageUrl,
                                        height: 100,
                                        width: 100,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            data.foodname,
                                            style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          Text(
                                            data.Description,
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: ColorsApp.secondary,
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 10,
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "₹  ${data.price}",
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: ColorsApp.Primary,
                                                    fontSize: 20,
                                                  ),
                                                ),
                                                SizedBox(width: 50),
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 4,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                    color: ColorsApp.Primary,
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      InkWell(
                                                        onTap: () {
                                                          if (data.quantity >
                                                              1) {
                                                            data.quantity--;
                                                            controller
                                                                .updatecart(
                                                                  data,
                                                                );
                                                            controller
                                                                .uploadcart(
                                                                  data,
                                                                );
                                                            controller
                                                                .calculateTotal();
                                                          } else {
                                                            data.quantity = 0;
                                                            controller
                                                                .updatecart(
                                                                  data,
                                                                );
                                                            controller
                                                                .uploadcart(
                                                                  data,
                                                                );
                                                          }
                                                        },
                                                        child: Icon(
                                                          Icons.remove,
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsGeometry.symmetric(
                                                              horizontal: 15,
                                                            ),
                                                        child: Text(
                                                          "${data.quantity}"
                                                              .toString(),
                                                          style: TextStyle(
                                                            fontSize: 20,
                                                          ),
                                                        ),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          data.quantity++;
                                                          controller.updatecart(
                                                            data,
                                                          );
                                                          controller.uploadcart(
                                                            data,
                                                          );
                                                          controller
                                                              .calculateTotal();
                                                        },
                                                        child: Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              SizedBox(
                height: 190,
                child: Card(
                  elevation: 10,
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                color: ColorsApp.Primary,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Delivery Address",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {
                                  Get.toNamed(AppRoutes.PROFILE);
                                },
                                child: Text(
                                  "change",
                                  style: TextStyle(
                                    color: ColorsApp.Primary,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Obx(() => Text(controller.address.value)),
                        Divider(height: 40),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.timer_outlined,
                              color: ColorsApp.Primary,
                            ),
                            SizedBox(width: 10),
                            Obx(
                              () => Text(
                                "Estimated Delivery  ${controller.estimatedtime.value}",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 100,
                width: double.infinity,
                child: Card(
                  elevation: 6,
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Total To Pay",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            color: ColorsApp.secondary,
                          ),
                        ),
                        SizedBox(height: 5),
                        Obx(
                          () => Text(
                            "₹  ${controller.totalamount.toString()}",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Obx(()=>Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Authbutton(label:"Place Order", ontap: () {

                  controller.placeorder();

                },isloading:controller.isloading.value),
              ),
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
