import 'package:basic/provider/authorprovider.dart';
import 'package:basic/provider/picprovider.dart';
import 'package:basic/provider/textprovider.dart';
import 'package:basic/provider/titleprovider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:basic/provider/counter_provider.dart';
import 'package:basic/pages/splash_screen.dart';
import 'package:basic/provider/productprovider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => TextProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CounterProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => Authorprovider(),
        ),
        ChangeNotifierProvider(
          create: (context) => (Picprovider()),
        ),
        ChangeNotifierProvider(
          create: (context) => (TitleProvider()),
        ),
        ChangeNotifierProvider(
          create: (context) => (ProductProvider()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Text Form',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

