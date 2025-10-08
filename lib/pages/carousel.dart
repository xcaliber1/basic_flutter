import 'package:basic/provider/picprovider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class Carousel_ extends StatefulWidget {
  const Carousel_({super.key});

  @override
  State<Carousel_> createState() => _Carousel_State();
}

class _Carousel_State extends State<Carousel_> {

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
            return Center(child: CircularProgressIndicator());
          } else if (picProvider.data.isEmpty) {
            return Center(child: Text('No data found'));
          } else {
            return Column(
              children: [
                CarouselSlider(
                    items: List.generate(picProvider.data.length, (i) => Container(
                      margin: EdgeInsets.all(6.0),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        image: DecorationImage(
                          image: NetworkImage('${picProvider.data[i].image}',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    ),
                    options: CarouselOptions(
                      height: 180.0,
                      enlargeCenterPage: true,
                      autoPlay: true,
                      aspectRatio: 16 / 9,
                      autoPlayCurve: Curves.fastOutSlowIn,
                      enableInfiniteScroll: true,
                      autoPlayAnimationDuration: Duration(milliseconds: 200),
                      viewportFraction: 0.8,
                    ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
