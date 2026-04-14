import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
// inisiali sasi data produk
  final String name;
  final String imageUrl;
  final int price;

  // constructor untuk menerima data produk
  HomePage({
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Home"),
        backgroundColor: Color.fromARGB(255, 11, 194, 255),
      ),
      body: Column(
        children: [
          Image.network(
            imageUrl,
            width: 200,
            height: 300,
            fit: BoxFit.cover,
          ),
          Text(
            name,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            price.toString(),
            style: TextStyle(
              color: const Color.fromARGB(255, 30, 206, 250),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          ElevatedButton(
            child: Text("Lihat Detail"),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      )
    );
  }
}