import 'package:basic/pages/image.dart';
import 'package:basic/pages/increment.dart';
import 'package:basic/pages/tab.dart';
import 'package:flutter/material.dart';
import 'package:basic/pages/page1.dart';
import 'package:basic/pages/apidata.dart';
import 'asset_image.dart';
import 'carousel.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/titleprovider.dart';







class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int pageIndex = 0;


  final List<Widget> pages = [
    const Page1(),
    const Increment(),
    const Apidata(),
    const Picimage(),
    const Assetimage(),
    const Tabbar(),
    const Carousel_(),
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TitleProvider>(context);
    final currentTitle = provider.getTitleAt(pageIndex);

    // final provider = Provider.of<TextProvider>(context);
   // final counter = Provider.of<CounterProvider>(context);
   // final ButtonStyle style = ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 20, color: Colors.red));
   //  return Scaffold(
   //    appBar: AppBar(title: const Text('Simple Text Form')),
   //    body: Padding(
   //      padding: const EdgeInsets.all(16),
   //      child: Column(
   //        children: [
   //          TextField(
   //            controller: myController,
   //            decoration: const InputDecoration(labelText: 'Enter text here'),
   //            textInputAction: TextInputAction.done,
   //            onSubmitted: (_) => _navigateToShowText(),
   //          ),SizedBox(height: 50.0),
   //          Text(
   //              myText,
   //              style: TextStyle(fontSize: 50),
   //          ),
   //          // Text(
   //          //    provider.items[0],
   //          //    style: TextStyle(fontSize: 20),
   //          // ),
   //          // Text(
   //          //   provider.items[1],
   //          //   style: TextStyle(fontSize: 20),
   //          // ),
   //          // Text(
   //          //   provider.items[2],
   //          //   style: TextStyle(fontSize: 20),
   //          // ),
   //          // Text(
   //          //   context.watch<CounterProvider>().counterValue.toString(),
   //          //   style: TextStyle(fontSize: 20, height: 5),
   //          // ),
   //          // Row(
   //          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
   //          //   children: [
   //          //     ElevatedButton(onPressed: (){
   //          //       counter.decrementNumber();
   //          //     }, child: const Text('-')),
   //          //     SizedBox(height: 10,),
   //          //     ElevatedButton(style: style, onPressed: (){
   //          //       counter.incrementNumber();
   //          //     }, child: const Text('+'),
   //          //     ),
   //          //   ],
   //          // )
   //        ],
   //      )
   //    ),
   //    floatingActionButton: FloatingActionButton.extended(
   //      onPressed: _navigateToShowText,
   //      label: const Text('Show Text'),
   //      icon: const Icon(Icons.arrow_forward),
   //    ),
   //    floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
   //
   //    drawer: Drawer(
   //      child: ListView(
   //        children: <Widget>[
   //           DrawerHeader(
   //            decoration: BoxDecoration(
   //              color: Colors.deepOrange,
   //            ),
   //            child: Text(
   //              myText,
   //              style: TextStyle(
   //                color: Colors.white,
   //                fontSize: 24,
   //              ),
   //            ),
   //          ),
   //          ListTile(
   //            title: const Text('Item 1'),
   //            leading:
   //            Icon(Icons.shopping_cart,),
   //
   //            // onTap: (){
   //            //   Navigator.pop(context);
   //            //   const snackBar=SnackBar(content: Text("Item 1 tapped"));
   //            //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
   //            // },
   //            onTap: _navigateToShowText,
   //          ),
   //          ListTile(
   //            title: const Text('Incre/Decre'),
   //            leading:
   //            Icon(Icons.calculate),
   //            onTap: (){
   //              // Navigator.pop(context);
   //              // const snackBar = SnackBar(content: Text("Item 2 tapped"));
   //              // ScaffoldMessenger.of(context).showSnackBar(snackBar);
   //
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Increment(title:'Increment/Decrement')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('Api Data'),
   //            leading:
   //            Icon(Icons.api),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Apidata(title:'Data from Swagger UI')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('Api Images'),
   //            leading:
   //            Icon(Icons.api),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Picimage(title:'Images')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('Assets Images'),
   //            leading:
   //            Icon(Icons.web_asset),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Assetimage(title:'Asset Images')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('TabView'),
   //            leading:
   //            Icon(Icons.tab),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Tabbar(title:'TabView')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('Carousel'),
   //            leading:
   //            Icon(Icons.view_carousel),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Carousel_(title:'Carousel')),
   //              );
   //            },
   //          ),
   //          ListTile(
   //            title: const Text('Badge'),
   //            leading:
   //            Icon(Icons.badge),
   //            onTap: (){
   //              Navigator.push(
   //                context,
   //                MaterialPageRoute(builder: (context) => Badge_(title:'Badge')),
   //              );
   //            },
   //          )
   //        ],
   //      ),
   //    ),
   //  );
    return Scaffold(
      appBar: AppBar(title: Text(currentTitle, style: const TextStyle(color: Colors.white),), backgroundColor: Colors.deepOrange,),
      body: pages[pageIndex],
      bottomNavigationBar: buildMyNavbar(context),
    );
  }
  Container buildMyNavbar (BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 0;
              });
            },
            icon:
            pageIndex == 0
                ? const Icon(
              Icons.home_filled,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.home_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 1;
              });
            },
            icon:
            pageIndex == 1
                ? const Icon(
              Icons.calculate,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.calculate_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 2;
              });
            },
            icon:
            pageIndex == 2
                ? const Icon(
              Icons.data_array,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.data_array_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 3;
              });
            },
            icon:
            pageIndex == 3
                ? const Icon(
              Icons.api,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.api_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 4;
              });
            },
            icon:
            pageIndex == 4
                ? const Icon(
              Icons.image,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.image_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 5;
              });
            },
            icon:
            pageIndex == 5
                ? const Icon(
              Icons.tab,
              color: Colors.white,
              size: 35,
            )
                : const Icon(
              Icons.tab_outlined,
              color: Colors.white,
              size: 35,
            ),
          ),
          IconButton(
            enableFeedback: false,
            onPressed: () {
              setState(() {
                pageIndex = 6;
              });
            },
            icon:
            pageIndex == 6
                ? const Icon(
                  Icons.view_carousel,
                  color: Colors.white,
                  size: 35,
                )
                : const Icon(
                  Icons.view_carousel_outlined,
                  color: Colors.white,
                  size: 35,
                ),
          ),
        ],
      ),
    );
  }

}
