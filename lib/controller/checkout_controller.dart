import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_reyhan/controller/cart_controller.dart';

class CheckoutController extends GetxController{
  final cartController = Get.find<CartController>();
  double get subtotal => cartController.totalHarga;

  double get persentaseDiskon {
    if (subtotal >= 400000 && subtotal <= 750000) {
      return 3;
    }else if (subtotal > 760000 && subtotal <= 1000000) {
      return 4;
    }else if (subtotal > 1000000) {
      return 5;
    }else {
      return 0;
    }
  }

  double get diskon {
    return subtotal * persentaseDiskon / 100;
  }

  double get hargaSetelahDiskon {
    return subtotal - diskon;
  }

  double get ppn {
    return subtotal * 5 / 100;
  }

  double get totalBayar {
    return hargaSetelahDiskon + ppn;
  }

  int get jumlahBarang => cartController.totalQuantity;

  String formatRupiah(double angka) {
    return 'Rp ${angka.toStringAsFixed(0)}';
  }

  void buatPesanan() {
    if(cartController.cartsItem.isEmpty){
      Get.snackbar("Pesanan Kosong", "Keranjang masih kosong");
      return;
    }

    cartController.cartsItem.clear();

    Get.snackbar("Pesanan Berhasil", "Pesanan Anda akan segera diproses");
    Get.back();
  }

}