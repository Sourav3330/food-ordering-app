import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/authentication/signup_controller.dart';

import '../../constants/colors.dart';
import '../../constants/widgets/authbutton.dart';

class SignupView extends GetView<SignupController> {
  @override
  Widget build(BuildContext context) {
    return
      SafeArea(child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor: ColorsApp.BackgroundPrimary,
          body: SingleChildScrollView(
            child: Obx(
                  () => controller.islogin.value
                  ? Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 100),
                    Center(
                      child: Text(
                        "Midnight Cravings",
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    SizedBox(height: 5),
                    Center(child:
                    Text(
                      "Lets start with your business essential",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: ColorsApp.secondary,
                      ),
                    ),
                    ),
                    SizedBox(height: 10),
                    Card(
                      elevation: 6,

                      color: ColorsApp.BackgroundSecondary,
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Partner Portal",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Secure access for restaurant operator",
                              style: TextStyle(
                                fontSize: 14,
                                color: ColorsApp.secondary,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Bussiness Email",
                              style: TextStyle(color: ColorsApp.secondary),
                            ),
                            SizedBox(height: 10),
                            Form(
                              key: controller.loginformKey,
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade900,
                                      borderRadius: BorderRadius.circular(
                                        15,
                                      ),
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.grey.shade900,
                                      ),
                                    ),
                                    child: TextFormField(
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "field should not be empty";
                                        } else {
                                          return null;
                                        }
                                      },
                                      controller: controller.email,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "abcd@gmail.com",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.mail,
                                          color: Colors.grey,
                                          size: 20,
                                        ),
                                        contentPadding:
                                        EdgeInsets.symmetric(
                                          vertical: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "Password",
                                    style: TextStyle(
                                      color: ColorsApp.secondary,
                                    ),
                                  ),
                                  SizedBox(height: 10),

                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade900,
                                      borderRadius: BorderRadius.circular(
                                        15,
                                      ),
                                      border: Border.all(
                                        width: 1,
                                        color: Colors.grey.shade900,
                                      ),
                                    ),
                                    child: TextFormField(
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "field should not be empty";
                                        } else {
                                          return null;
                                        }
                                      },
                                      controller: controller.paas,
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        focusColor: Colors.greenAccent,
                                        hintText: "Password",
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade600,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.lock,
                                          color: Colors.grey,
                                          size: 20,
                                        ),
                                        contentPadding:
                                        EdgeInsets.symmetric(
                                          vertical: 10,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Authbutton(
                                  label: "Access Portal",
                                  ontap: () {
                                    if (controller
                                        .loginformKey
                                        .currentState!
                                        .validate()) {
                                      controller.login();
                                    }
                                  },
                                  isloading: controller.loginloading.value,
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Center(
                              child: Text(
                                "New to midnight cravings",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: ColorsApp.secondary,
                                ),
                              ),
                            ),
                            Center(
                              child: InkWell(
                                onTap: () {
                                  controller.authsignup();
                                },
                                child: Text(
                                  "Become a partner",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.deepOrange,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
                  : Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 100),
                    Center(
                      child: Text(
                        "MidNight Cravings",
                        style: TextStyle(
                          fontSize: 35,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Padding(
                      padding: const EdgeInsets.only(left: 23, right: 23),
                      child: Text(
                        "Join an exclusive network of high-end culinary establishment. Let`s start with your business essentials",
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 15,
                          color: ColorsApp.secondary,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Card(
                      color: ColorsApp.BackgroundSecondary,
                      child: Padding(
                        padding: EdgeInsetsGeometry.all(30),
                        child: Form(
                          key: controller.signupformKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Create Account",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color:ColorsApp.Primary
                                ),
                              ),
                              Text(
                                "Provide your essential credentials",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: ColorsApp.secondary,
                                ),
                              ),
                              SizedBox(height: 20),
                              SizedBox(height: 20),
                              Text(
                                "Full Name",
                                style: TextStyle(
                                  color: ColorsApp.secondary,
                                ),
                              ),
                              SizedBox(height: 10),
                              Form(
                                key: controller.loginformKey,
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade900,
                                        borderRadius: BorderRadius.circular(
                                          15,
                                        ),
                                        border: Border.all(
                                          width: 1,
                                          color: Colors.grey.shade900,
                                        ),
                                      ),
                                      child: TextFormField(
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "field should not be empty";
                                          } else {
                                            return null;
                                          }
                                        },
                                        controller: controller.UserName,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: "Enter Name",
                                          hintStyle: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                          prefixIcon: Icon(
                                            Icons.drive_file_rename_outline,
                                            color: Colors.grey,
                                            size: 20,
                                          ),
                                          contentPadding:
                                          EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      "Email-Address",
                                      style: TextStyle(
                                        color: ColorsApp.secondary,
                                      ),
                                    ),
                                    SizedBox(height: 10),

                                    Container(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade900,
                                        borderRadius: BorderRadius.circular(
                                          15,
                                        ),
                                        border: Border.all(
                                          width: 1,
                                          color: Colors.grey.shade900,
                                        ),
                                      ),
                                      child: TextFormField(
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "field should not be empty";
                                          } else {
                                            return null;
                                          }
                                        },
                                        controller: controller.email,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          focusColor: Colors.greenAccent,
                                          hintText: "abcd@gmail.com",
                                          hintStyle: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                          prefixIcon: Icon(
                                            Icons.lock,
                                            color: Colors.grey,
                                            size: 20,
                                          ),
                                          contentPadding:
                                          EdgeInsets.symmetric(
                                            vertical: 10,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                "Phone Number",
                                style: TextStyle(
                                  color: ColorsApp.secondary,
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade900,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.grey.shade900,
                                  ),
                                ),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Should not Empty";
                                    } else {
                                      return null;
                                    }
                                  },
                                  controller: controller.Phone,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    focusColor: Colors.greenAccent,
                                    hintText: "Phone",
                                    hintStyle: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.food_bank_outlined,
                                      color: Colors.grey,
                                      size: 20,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Password",
                                style: TextStyle(
                                  color: ColorsApp.secondary,
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade900,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.grey.shade900,
                                  ),
                                ),
                                child: TextFormField(
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Should not Empty";
                                    } else {
                                      return null;
                                    }
                                  },
                                  controller: controller.paas,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    focusColor: Colors.greenAccent,
                                    hintText: "password",
                                    hintStyle: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.contact_page_outlined,
                                      color: Colors.grey,
                                      size: 20,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Address",
                                style: TextStyle(
                                  color: ColorsApp.secondary,
                                ),
                              ),
                              SizedBox(height: 10),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade900,
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 1,
                                    color: Colors.grey.shade900,
                                  ),
                                ),
                                child: TextFormField(

                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return "Should not empty";
                                    } else {
                                      return null;
                                    }
                                  },
                                  controller: controller.address,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    focusColor: Colors.greenAccent,
                                    hintText: "Enter Home Address",
                                    hintStyle: TextStyle(
                                      color: Colors.grey.shade600,
                                    ),
                                    prefixIcon: Icon(
                                      Icons.local_pizza_sharp,
                                      color: Colors.grey,
                                      size: 20,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(15),
                                  child: Authbutton(
                                    label: "Next",
                                    ontap: () {
                                      if (controller
                                          .signupformKey
                                          .currentState!
                                          .validate()) {
                                        controller.signup();
                                      }
                                    },
                                    isloading: controller.signuploading.value,
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Center(
                                child: Text(
                                  "New to midnight cravings",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: ColorsApp.secondary,
                                  ),
                                ),
                              ),
                              Center(
                                child: InkWell(
                                  onTap: () {
                                    controller.islogin.value = true;
                                  },
                                  child: Text(
                                    "Back to login",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.deepOrange,
                                    ),
                                  ),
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
      ),);
  }
}
