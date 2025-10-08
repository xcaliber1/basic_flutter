import 'package:basic/pages/product1.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/textprovider.dart';


class ShowText extends StatelessWidget {
  const ShowText({super.key, required this.data});
  final String data;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TextProvider>(context);
    final item = provider.items;


    return Scaffold(
        appBar: AppBar(title: Text(data, style: const TextStyle(color: Colors.white),),
          backgroundColor: Colors.deepOrange,
        ),
        body: ListView.builder(
            itemCount: item.length,
            itemBuilder: (BuildContext context, int index){
              final items = item[index];
              // return ListTile(
              //   leading: const Icon(Icons.list),
              //   trailing: IconButton(
              //     icon: Icon(Icons.delete),
              //     onPressed: (){
              //       provider.removeAt(index);
              //     },
              //   ),
              //   title: Text(item[index]),
              //   onTap: () {
              //       Navigator.of(context).push(
              //         MaterialPageRoute(builder: (_) => Product1(title: item[index],)),
              //       );
              //   },
              // );

              return Dismissible(
                  key: Key(items),
                  onDismissed: (direction) {
                    provider.removeAt(index);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar (content: Text('$items deleted')));
                  },
                  background: Container(color: Colors.red,),  
                  child: GestureDetector(
                    child: ListTile(
                        leading: const Icon(Icons.list),
                        trailing: Icon(Icons.delete,color: Colors.red,),
                        title: Text(items)),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => Product1(title: items,)),
                      );
                    },
                  ),
              );
            },
        )
    );
  }
}
