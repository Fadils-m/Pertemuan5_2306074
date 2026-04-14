import 'package:flutter/material.dart';
import 'second_page.dart';
import 'home_page.dart';

void main() {
  runApp(MyApp());
    
}

class MyApp extends StatelessWidget {
  // membuat data produk
  final String name = "Produk A";
  final int price = 2000000;
  final String imageUrl = "https://picsum.photos/200/300?grayscale";
  final String description = "Deskripsi produk A";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //inisialisasi
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(
          name: name,
          imageUrl: imageUrl,
          price: price,
        ),



        '/second': (context) => SecondPage(
          name: name,
          price: price.toString(),
          imageUrl: imageUrl,
          description: description,
        ),
      },
    );
  }
}