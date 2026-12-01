
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../modul/login_model.dart';
import '../routes.dart';

class LoginController extends GetxController {

  TextEditingController txtUser = TextEditingController();
  TextEditingController txtPass = TextEditingController();

  var isLoading = false.obs;
  var loginModel = Rxn<LoginModel>();

  void login() async {

    // Validasi input
    if (txtUser.text.trim().isEmpty || txtPass.text.isEmpty) {
      Get.snackbar('Error', 'Please input username and password');
      return;
    }

    try {
      isLoading.value = true;

      final url = Uri.parse(
        'https://mediadwi.com/api/latihan/login',
      );

      final response = await http.post(
        url,
        body: {
          'username': txtUser.text.trim(),
          'password': txtPass.text,
        },
      );

      // Debug response
      debugPrint('Status Code: ${response.statusCode}');
      debugPrint('Response: ${response.body}');

      if (response.statusCode == 200) {

        loginModel.value = loginModelFromJson(response.body);

        Get.snackbar('Success', 'Login Success');

        Get.offNamed(Routes.mainMenuPage);

      } else {
        Get.snackbar('Error', 'Login Failed');
      }

    } catch (err) {

      debugPrint('Login Error: $err');

      Get.snackbar('Error', err.toString());

    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    txtUser.dispose();
    txtPass.dispose();
    super.onClose();
  }
}
