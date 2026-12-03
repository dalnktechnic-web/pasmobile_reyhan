import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../controller/detail_makanan_controller.dart';
import '../controller/cart_controller.dart';

class DetailMakananPage extends StatelessWidget {
  const DetailMakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailMakananController());
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Makanan"),
      ),
      body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Image.asset(
                    controller.gambar,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        size: 50,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  controller.namaMakanan,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Harga: Rp.${controller.harga}",
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  controller.deskripsi,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 20),
                //   Jumlah Makanan yang dibeli
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Text(
                    "Jumlah Makanan yang dibeli",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: TextField(
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    controller: controller.txtProduk,
                    decoration: const InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(16))
                        ),
                        labelText: 'Jumlah Produk'
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(onPressed: (){
                      final jumlah = int.tryParse(controller.txtProduk.text) ?? 0;
                      if(jumlah <= 0 ){
                        Get.snackbar("Peringatan", "Masukkan Jumlah Makanan");
                        return;
                      }

                      final cartController = Get.find<CartController>();
                      cartController.addToCart({
                        'namaMakanan': controller.namaMakanan,
                        'harga': double.tryParse(controller.harga.toString()) ?? 0.0,
                        'jumlah': jumlah,
                        'gambar': controller.gambar,
                      });

                      Get.snackbar('Berhasil', '${controller.namaMakanan} ditambahkan ke cart');
                    },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)
                            )
                        ),
                        child: const Text('Tambah Ke Keranjang', style: TextStyle(fontSize: 18))),
                  ),
                ),
              ],
            ),
          )
      ),
    );
  }
}
