import 'package:get/get.dart';

class CartController extends GetxController{
  var cartsItem = [].obs;

//   menambahkan item
  void addToCart(Map<String, dynamic> produk){
    final jumlahDipilih = int.tryParse(produk['jumlah'].toString()) ?? 1;
    int index = cartsItem.indexWhere(
            (item) => item['namaMakanan'] == produk['namaMakanan'] && item['harga'] == produk['harga']
    );

    if(index != -1){
      cartsItem[index]['jumlah'] =
          (int.tryParse(cartsItem[index]['jumlah'].toString()) ?? 0) +
              jumlahDipilih;
      cartsItem.refresh();
    }else{
      cartsItem.add({
        ...produk,
        'jumlah': jumlahDipilih,
      });
    }
  }

  void tambah(int index){
    cartsItem[index]['jumlah']++;
    cartsItem.refresh();
  }

  void kurang(int index){
    if(cartsItem[index]['jumlah'] > 1){
      cartsItem[index]['jumlah']--;
      cartsItem.refresh();
    }else{
      cartsItem.removeAt(index);
      cartsItem.refresh();
    }
  }

  void hapus(int index){
    cartsItem.removeAt(index);
    cartsItem.refresh();
  }

  // hitung jumlah harga
  double get totalHarga{
    double total = 0;
    for (var item in cartsItem){
      double harga = double.tryParse(item['harga'].toString()) ?? 0;
      int jumlah = int.tryParse(item['jumlah'].toString()) ?? 0;

      total += harga * jumlah;
    }
    return total;
  }

//   hitung total jumlah barang
  int get totalQuantity{
    int total = 0;
    for (var item in cartsItem){
      total += item['jumlah'] as int;
    }
    return total;
  }
}

// namaMakanan: "Nasi Goreng Spesial",
// harga: 25000,
// deskripsi: "Nasi goreng bumbu rempah dengan telur mata sapi,ayam suwir, dan kerupuk." ,
// gambar: 'images/nasgorspesial.jpg'),