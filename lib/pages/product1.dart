import 'package:flutter/material.dart';
import 'package:hover_menu/hover_menu.dart';


class Product1 extends StatefulWidget {
  String title;
  Product1({super.key, required this.title});

  @override
  State<Product1> createState() => _Product1State();
}

class _Product1State extends State<Product1> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text(widget.title, style: const TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Text('Sample')
      )
    );
  }
}
