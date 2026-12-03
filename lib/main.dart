import 'package:flutter/material.dart';
import 'package:pas_reyhan/routes.dart';
import 'package:get/get.dart';

import 'controller/cart_controller.dart';

void main() {
  Get.put(CartController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: "Belajar Flutter",
      initialRoute: Routes.loginPage,
      getPages: Routes.pages,
    );
  }
}