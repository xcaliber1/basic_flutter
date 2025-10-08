import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/authorprovider.dart';
import 'authors.dart';
import 'package:skeletonizer/skeletonizer.dart';


class Apidata extends StatefulWidget {
  const Apidata({super.key,});

  @override
  State<Apidata> createState() => _ApidataState();
}

class _ApidataState extends State<Apidata> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Authorprovider>(context, listen: false).fetchData();
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      // appBar: AppBar(title: Text(widget.title, style: const TextStyle(color: Colors.white),),
      //   backgroundColor: Colors.deepOrange,
      // ),
      body: Consumer<Authorprovider>(
        builder: (context, authorProvider, child) {
          if(authorProvider.isLoading) {
            return Skeletonizer(enabled: true, child:  ListView.builder(
                itemCount: authorProvider.data.length,
                itemBuilder: (context, index){
                  final item = authorProvider.data[index];
                  return Card(
                      shadowColor: Colors.deepOrange,
                      margin: EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Icon(Icons.info),
                        title: Text('Number: ${item.id}'),
                        subtitle: Text('Name: ${item.firstName} ${item.lastName}'),
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Authors(
                                    id: item.id,
                                    firstname: item.firstName,
                                    lastname: item.lastName)),
                          );
                        },
                      )
                  );
                }
            ),);
          } else if (authorProvider.data.isEmpty) {
            return Center(child: Text('No data found'));
          } else {
            return ListView.builder(
                itemCount: authorProvider.data.length,
                itemBuilder: (context, index){
                  final item = authorProvider.data[index];
                  return Card(
                      shadowColor: Colors.deepOrange,
                      margin: EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: Icon(Icons.info),
                        title: Text('Number: ${item.id}'),
                        subtitle: Text('Name: ${item.firstName} ${item.lastName}'),
                        onTap: (){
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Authors(
                                    id: item.id,
                                    firstname: item.firstName,
                                    lastname: item.lastName)),
                          );
                          },
                      )
                  );
                }
                );
          }
          },
      ),
    );
  }
}
