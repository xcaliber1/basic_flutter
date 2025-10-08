import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class Assetimage extends StatefulWidget {
  const Assetimage({super.key});

  @override
  State<Assetimage> createState() => _AssetimageState();
}

class _AssetimageState extends State<Assetimage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      // appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          children: <Widget>[
            Image.asset('assets/images/img_1.png',
              height: 200,
              width: 300,
              opacity:
              const AlwaysStoppedAnimation<double>(0.5),
            ),
            Image.asset('assets/images/img_3.gif',
              height: 150,
              width: 300,
            ),SizedBox(height: 10),
            Image.asset('assets/images/img_2.jpg',
              height: 150,
              width: 300,
            )
          ],
        ),
      ),
    );
  }
}
