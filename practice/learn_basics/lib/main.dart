import 'package:flutter/material.dart';
import 'package:learn_basics/nav.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Navbar',
      home: MyHomePage(),
    );
  }
}


