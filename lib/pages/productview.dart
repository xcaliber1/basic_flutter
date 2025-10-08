import 'package:basic/provider/picprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class Productview extends StatefulWidget {
  String title;
  String image;
  String heroTag;
  Productview({super.key, required this.title, required this.image, required this.heroTag});

  @override
  State<Productview> createState() => _ProductviewState();
}

class _ProductviewState extends State<Productview> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Picprovider>(context, listen: false).fetchData();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text(widget.title, style: const TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepOrange,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 50),
        child: Center(
          child: Column(
            children: <Widget>[
              Hero(
                  tag: widget.heroTag,
                  child: CircleAvatar(
                    radius: 100,
                    backgroundColor: Colors.grey[200],
                    child: ClipOval(
                      child: Image.network(
                        widget.image,
                        width: 200,
                        height: 200,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image, size: 50,);
                        },
                      ),
                    ),
                  )
              ),
              SizedBox(height: 10,),
              Text(widget.title,
                style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic),
              )
            ]
          ),
        ),
      )
    );
  }
}
