import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/cart/cart_controller.dart';
import 'package:zommato_user_app/constants/colors.dart';

class CartView extends GetView<CartController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Checkout",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w800,color: Colors.white),),
        
      ),
      body:

      Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text("Your Orders",style: TextStyle(fontWeight: FontWeight.w500),),
          TextButton(onPressed: (){controller.listenCart();}, child:Icon(Icons.add_circle_rounded)),

          Obx(()=>
             Expanded(
              child: ListView.builder(
                //shrinkWrap: true,
                  itemCount:
                  controller.cartitems.length,
                  itemBuilder:
                  (context,index){
                    var data = controller.cartitems[index];
                return
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: SizedBox(
                      height:150 ,
                      width: double.infinity,
                      child: Card(
                        color: ColorsApp.secondary,
                        elevation: 6,
                        // child: Row(children: [
                        //   //Image.network(data.imageUrl,height:100 ,width: 100,)
                        // ],),
                      ),
                    ),
                  );
              }),
            ),
          )


        ],),
      ),
    );
  }
}
