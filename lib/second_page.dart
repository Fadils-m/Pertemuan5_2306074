import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
// inisialisasi data produk
final String name;
final String price;
final String imageUrl;
final String description;

// konstruktor untuk menerima data produk
const SecondPage({
  required this.name,
  required this.price,
  required this.imageUrl,
  required this.description,
});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Kedua"),
        backgroundColor: Color.fromARGB(255, 50, 183, 255),
      ),
      




      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            width: double.infinity,
            height: 500,
            fit: BoxFit.cover,
          ),
          Text(name, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(price, style: TextStyle(fontSize: 20, color: Colors.green)),
          Text(description, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}