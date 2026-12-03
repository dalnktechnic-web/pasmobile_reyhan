import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:pas_reyhan/menu/cart.dart';
import 'package:pas_reyhan/menu/feat.dart';
import 'package:pas_reyhan/menu/home.dart';
import 'package:pas_reyhan/menu/checkout.dart';


import '../menu/profile.dart';

class MainMenuController extends GetxController{
  final RxInt selectedIndex = 0.obs;
  final List<Widget> listPages = [
    Home(),
    Feat(),
    Cart(),
    Checkout(),
    Profile(),
  ];

  void changePage(int index){
    selectedIndex.value = index;
  }
}