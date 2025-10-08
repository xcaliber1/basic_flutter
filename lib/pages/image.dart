import 'package:basic/pages/product1.dart';
import 'package:basic/pages/productview.dart';
import 'package:basic/provider/picprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class Picimage extends StatefulWidget {
  const Picimage({super.key});

  @override
  State<Picimage> createState() => _PicimageState();
}

class _PicimageState extends State<Picimage> {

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
      // appBar: AppBar(title: Text(widget.title, style: const TextStyle(color: Colors.white),), backgroundColor: Colors.deepOrange,),
        body: Consumer<Picprovider>(
          builder: (context, picProvider, child) {
            if(picProvider.isLoading) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Loading...',
                  style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Align(
                      alignment: Alignment.bottomCenter,
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.white,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.deepOrange),
                        minHeight: 10.0,
                      ),
                  ),
                ]
              );
            } else if (picProvider.data.isEmpty) {
              return Center(child: Text('No data found'));
            } else {
              return ListView.builder(
                  itemCount: picProvider.data.length,
                  itemBuilder: (context, index){
                    final item = picProvider.data[index];

                    // return Column(
                    //   children: [
                    //     Card(
                    //       shadowColor: Colors.deepOrange,
                    //       margin: EdgeInsets.all(8.0),
                    //       child: Image.network('${item.image}',
                    //         errorBuilder: (context, error, stackTrace){
                    //         return const Icon(Icons.broken_image);
                    //         },
                    //         width: 200,
                    //         height: 200,
                    //         fit: BoxFit.cover,
                    //       ),
                    //     ),
                    //     Text('Title: ${item.name}')
                    //   ],
                    // )

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Hero(
                          tag: 'hero-tag-$index',
                          child: Image.network('${item.image}',
                            errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image);
                            },
                            // width: 200,
                            // height: 200,
                            fit: BoxFit.cover,
                          )
                        ),
                        title: Text('${item.name}'),
                        onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => Productview(title: '${item.name}', image: '${item.image}', heroTag: 'hero-tag-$index',)),
                            );
                        },
                      ),
                    );
                  }
                  );
            }
            },
        ),
    );
  }
}
