import 'package:flutter/material.dart';
import 'package:basic/provider/picprovider.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/productprovider.dart';
import 'package:basic/pages/products.dart';




class Tabbar extends StatefulWidget {
  const Tabbar({super.key});

  @override
  State<Tabbar> createState() => _TabbarState();
}

class _TabbarState extends State<Tabbar> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Picprovider>(context, listen: false).fetchData();
      Provider.of<ProductProvider>(context, listen: false).fetchData();

    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        // AppBar removed
        body: Column(
          children: [
            const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.people)),
                Tab(icon: Icon(Icons.image)),
              ],
              labelColor: Colors.deepOrange,
              unselectedLabelColor: Colors.grey,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(
                    child: Consumer<ProductProvider>(
                      builder: (context, productProvider, child) {
                        if (productProvider.isLoading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (productProvider.prod.isEmpty) {
                          return const Center(child: Text('No data found'));
                        } else {
                          return ListView.builder(
                            itemCount: productProvider.prod.length,
                            itemBuilder: (context, index) {
                              final item = productProvider.prod[index];
                              return Card(
                                shadowColor: Colors.deepOrange,
                                margin: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  leading: const Icon(Icons.info),
                                  title: Text('Title: ${item.title}'),
                                  subtitle: Text('Description: ${item.description}'),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => Products(
                                          id: '${item.id}',
                                          description: '${item.description}',
                                          image: '${item.category?.image}'
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          );
                        }
                      },
                    ),
                  ),
                  Center(
                    child: Consumer<Picprovider>(
                      builder: (context, picProvider, child) {
                        if (picProvider.isLoading) {
                          return const Center(child: CircularProgressIndicator());
                        } else if (picProvider.data.isEmpty) {
                          return const Center(child: Text('No data found'));
                        } else {
                          return ListView.builder(
                            itemCount: picProvider.data.length,
                            itemBuilder: (context, index) {
                              final item = picProvider.data[index];
                              return Column(
                                children: [
                                  Card(
                                    shadowColor: Colors.deepOrange,
                                    margin: const EdgeInsets.all(8.0),
                                    child: Image.network(
                                      '${item.image}',
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(Icons.broken_image);
                                      },
                                      width: 200,
                                      height: 200,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Text('Title: ${item.name}')
                                ],
                              );
                            },
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
