import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/authorprovider.dart';


class Authors extends StatefulWidget {
  int id;
  String firstname;
  String lastname;
  Authors({super.key,
    required this.id,
    required this.firstname,
    required this.lastname});

  @override
  State<Authors> createState() => _AuthorsState();
}

class _AuthorsState extends State<Authors> {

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
      appBar: AppBar(title: Text('Number: ${widget.id}', style: const TextStyle(color: Colors.white),),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Consumer<Authorprovider>(
          builder: (context, authorProvider, child){
            return authorProvider.isLoading ?
            const CircularProgressIndicator()
                : authorProvider.error != null
                ? Text('Error: ${authorProvider.error}')
                : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  'FirstName: ${widget.firstname}',
                  style: TextStyle(fontSize: 20),
                ),
                Text(
                  'LastName: ${widget.lastname}',
                  style: TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 20,),
                ElevatedButton(
                    onPressed: () async{
                      showDialog(
                          context: context,
                          builder: (BuildContext context){
                            return AlertDialog(
                                title: const Text('Data Sent'),
                                content: const Text('Data sent successfully.'),
                                actions: <Widget>[
                                  TextButton(
                                      onPressed: (){
                                        Navigator.of(context).pop();
                                        Navigator.of(context).pop();
                                      }, child: const Text('Close'))
                                ],);
                          });
                      await authorProvider.sendDataToInternet(
                          id: widget.id,
                          firstName: widget.firstname,
                          lastName: widget.lastname);
                    }, child: Text('Send Data'),)
              ],
            );
          },
        ),
      )
    );
  }
}
