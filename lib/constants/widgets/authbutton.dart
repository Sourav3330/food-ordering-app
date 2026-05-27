import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:zommato_user_app/constants/colors.dart';

import '../colors.dart';

class Authbutton extends StatelessWidget {

  const Authbutton({super.key, required this.label, required this.ontap,this.isloading=false});
  final String label;
  final VoidCallback ontap;
  final bool isloading;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:isloading?null:ontap,
      child: Container(
        decoration: BoxDecoration(
          color: ColorsApp.Primary,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            top: 15,
            bottom: 15,
            left: 110,
            right: 110,
          ),
          child:
          Center(child: !isloading ? Text(
               label,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ):SizedBox(width: 20,height:20,child: Center(child: CircularProgressIndicator(),),),
        ),
        ),
      ),
    );
  }
}
