import 'package:get/get.dart';

import '../modul/makanan_model.dart';


class ListMakananController extends GetxController{
  final List<MakananModel> listMakanan = [
    MakananModel(
        namaMakanan: "Nasi Goreng Spesial",
        harga: 25000,
        deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk." ,
        gambar: 'images/nasigorengspesiall.jpg'),
    MakananModel(
        namaMakanan: "Ayam Bakar Madu",
        harga: 30000,
        deskripsi: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan." ,
        gambar: 'images/ayambakarmadu.png'),
    MakananModel(
        namaMakanan: "Sate Ayam Madura",
        harga: 28000,
        deskripsi: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental." ,
        gambar: 'images/sateayammadura.jpg'),
    MakananModel(
        namaMakanan: "Mie Ayam Bakso",
        harga: 28000,
        deskripsi: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi." ,
        gambar: 'images/mieayambakso.jpg'),
    MakananModel(
        namaMakanan: "Es Teh Manis Jumbo",
        harga: 8000,
        deskripsi: "Es teh manis segar pelepas dahaga ukuran jumbo." ,
        gambar: 'images/esteh.jpeg'),
  ];
  final RxList<MakananModel> makananList = <MakananModel>[].obs;

  @override
  void onInit(){
    super.onInit();
    makananList.assignAll(listMakanan);
  }

  Future<void> refreshProduk() async {
    await Future.delayed(const Duration(seconds: 1));
    makananList.assignAll(listMakanan);
  }
}
