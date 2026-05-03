import 'package:flutter/material.dart';

class DetailProduk extends StatelessWidget {
  final String nama;

  DetailProduk({required this.nama});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Detail"), backgroundColor: Color(0xffffffff)),
      body: Center(
        child: Card(
          color: Colors.grey[900],
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_bag, size: 60, color: Colors.orange),
                SizedBox(height: 10),
                Text(nama, style: TextStyle(color: Colors.white, fontSize: 20)),
                SizedBox(height: 10),
                Text("Harga: Rp 100.000",
                    style: TextStyle(color: Colors.green)),
                SizedBox(height: 15),
                ElevatedButton.icon(
                  icon: Icon(Icons.shopping_cart),
                  label: Text("Tambah ke Keranjang"),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Ditambahkan ke keranjang")),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
