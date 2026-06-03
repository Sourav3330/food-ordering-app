import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../Models/allfoods.dart';

class OrdersController extends GetxController {
  List<String>category =["Pizza","Burger"];
  final FirebaseFirestore instance = FirebaseFirestore.instance;

}