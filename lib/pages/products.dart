import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/productprovider.dart';


class Products extends StatefulWidget {
  final String id;
  final String description;
  final String image;
  const Products({super.key, required this.id, required this.description, required this.image});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductProvider>(context, listen: false);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text('Number: ${widget.id}', style: const TextStyle(color: Colors.white),),
          backgroundColor: Colors.deepOrange,
        ),
        body: Center(
          child: Consumer<ProductProvider>(
            builder: (context, productProvider, child){
              return productProvider.isLoading ?
              const CircularProgressIndicator()
                  : productProvider.error != null
                  ? Text('Error: ${productProvider.error}')
                  : GridView.count(
                primary: false,
                padding: const EdgeInsets.all(20),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                crossAxisCount: 2,
                children: <Widget>[
                  Container(
                      padding: const EdgeInsets.only(bottom: 20),
                      color: Colors.deepOrange[100],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.network(widget.image,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Text(widget.description)
                        ],
                      )
                  ),
                  Container(
                    padding: const EdgeInsets.only(bottom: 20),
                    color: Colors.deepOrange[100],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Image.network(widget.image,
                        width: 300,
                        height: 200,
                        fit: BoxFit.cover,
                        ),
                        SizedBox(height: 10),
                        Text(widget.description)
                      ],
                    )
                  ),
                  Container(
                      padding: const EdgeInsets.only(bottom: 20),
                      color: Colors.deepOrange[100],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.network(widget.image,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Text(widget.description)
                        ],
                      )
                  ),
                  Container(
                      padding: const EdgeInsets.only(bottom: 20),
                      color: Colors.deepOrange[100],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.network(widget.image,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Text(widget.description)
                        ],
                      )
                  ),
                  Container(
                      padding: const EdgeInsets.only(bottom: 20),
                      color: Colors.deepOrange[100],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.network(widget.image,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Text(widget.description)
                        ],
                      )
                  ),
                  Container(
                      padding: const EdgeInsets.only(bottom: 20),
                      color: Colors.deepOrange[100],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Image.network(widget.image,
                            width: 300,
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 10),
                          Text(widget.description)
                        ],
                      )
                  ),
                ],
              );
            },
          ),
        )
    );
  }
}
