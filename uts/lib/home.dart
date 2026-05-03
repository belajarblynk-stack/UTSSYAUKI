import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Toko Pria"),
        backgroundColor: Color(0xffffffff),
      ),
      body: ListView(
        children: [
          // 🔥 Banner
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Colors.black, Colors.orange],
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.shopping_bag, size: 50, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Diskon Spesial Hari Ini 🔥",
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),

          // ⭐ Produk unggulan
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "⭐ Produk Unggulan",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),

          card("Sepatu Pria"),
          card("Jaket Keren"),
        ],
      ),
    );
  }

  Widget card(String nama) {
    return Card(
      color: Colors.grey[900],
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: ListTile(
        leading: Icon(Icons.local_mall, color: Colors.orange),
        title: Text(nama, style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}
