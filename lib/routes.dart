import 'package:get/get.dart';
import 'package:pas_reyhan/page/detail_makanan_page.dart';
import 'package:pas_reyhan/page/login_page.dart';
import 'package:pas_reyhan/page/main_menu_page.dart';

import 'menu/checkout.dart';

class Routes {
  static const String loginPage ='/loginPage';
  static const String mainMenuPage = '/mainMenuPage';
  static const String detailMakananPage = '/detailMakananPage';
  static const String checkout = '/checkout';

  static final pages = [
    GetPage(name: loginPage, page: () => LoginPage()),
    GetPage(name: mainMenuPage, page: () => MainMenuPage()),
    GetPage(name: detailMakananPage, page: () => DetailMakananPage()),
    GetPage(name: checkout, page: () => Checkout()),
  ];
}
