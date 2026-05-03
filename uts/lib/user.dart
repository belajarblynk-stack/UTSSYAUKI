import 'package:flutter/material.dart';

class UserPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Color(0xffffffff),
      ),
      body: ListView(
        children: [
          SizedBox(height: 20),

          // 🧑 Avatar + Nama
          Column(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.orange,
                child: Icon(Icons.person, size: 50, color: Colors.white),
              ),
              SizedBox(height: 10),
              Text(
                "Syauki Store",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Member Gold 🏆",
                style: TextStyle(color: Colors.orange),
              ),
            ],
          ),

          SizedBox(height: 20),

          // 📊 Statistik
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              stat("12", "Pesanan"),
              stat("5", "Wishlist"),
              stat("3", "Keranjang"),
            ],
          ),

          SizedBox(height: 20),

          // ⚡ Menu
          menu(Icons.shopping_bag, "Pesanan Saya"),
          menu(Icons.favorite, "Wishlist"),
          menu(Icons.shopping_cart, "Keranjang"),
          menu(Icons.settings, "Pengaturan"),
          menu(Icons.logout, "Logout"),
        ],
      ),
    );
  }

  Widget stat(String angka, String label) {
    return Column(
      children: [
        Text(
          angka,
          style: TextStyle(
            color: Colors.orange,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: TextStyle(color: Colors.white)),
      ],
    );
  }

  Widget menu(IconData icon, String title) {
    return Card(
      color: Colors.grey[900],
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: TextStyle(color: Colors.white)),
        trailing: Icon(Icons.arrow_forward, color: Colors.white),
        onTap: () {
          // bisa ditambah navigasi nanti
        },
      ),
    );
  }
}
