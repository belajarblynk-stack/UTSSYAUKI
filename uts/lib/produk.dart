import 'package:flutter/material.dart';
import 'detail_produk.dart';

class ProdukPage extends StatefulWidget {
  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  List<String> produk = ["Sepatu", "Jaket", "Kaos", "Topi"];
  List<String> tampil = [];
  Set<String> fav = {};

  @override
  void initState() {
    tampil = produk;
    super.initState();
  }

  void cari(String key) {
    setState(() {
      tampil = produk
          .where((p) => p.toLowerCase().contains(key.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff000000),
      appBar: AppBar(title: Text("Produk"), backgroundColor: Color(0xffffffff)),
      body: Column(
        children: [
          // 🔍 Search
          Padding(
            padding: EdgeInsets.all(10),
            child: TextField(
              onChanged: cari,
              decoration: InputDecoration(
                hintText: "Cari produk...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tampil.length,
              itemBuilder: (context, i) {
                String p = tampil[i];
                return Card(
                  color: Colors.grey[900],
                  child: ListTile(
                    leading: Icon(Icons.store, color: Colors.orange),
                    title: Text(p, style: TextStyle(color: Colors.white)),
                    trailing: IconButton(
                      icon: Icon(
                        fav.contains(p)
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          fav.contains(p) ? fav.remove(p) : fav.add(p);
                        });
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailProduk(nama: p),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
