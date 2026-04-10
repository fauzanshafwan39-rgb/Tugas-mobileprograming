import 'package:flutter/material.dart';

class ProdukDetail extends StatefulWidget {
  // Variabel untuk menampung data yang dikirim dari Form
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  // Constructor: Inilah "pintu" masuk datanya
  const ProdukDetail({
    super.key, 
    required this.kodeProduk, 
    required this.namaProduk, 
    required this.harga
  });

  @override
  _ProdukDetailState createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // widget. digunakan untuk mengambil data dari class ProdukDetail di atas
          Text("Kode Produk : " + widget.kodeProduk),
          Text("Nama Produk : ${widget.namaProduk}"),
          Text("Harga : ${widget.harga.toString()}"),
        ],
      ),
    );
  }
}