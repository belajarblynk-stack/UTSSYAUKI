import 'package:flutter/material.dart';

class KeranjangPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar:
          AppBar(title: Text("Keranjang"), backgroundColor: Color(0xffffffff)),
      body: Center(
        child: Text(
          "Keranjang Kosong 🛒",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
