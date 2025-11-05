import 'package:flutter/material.dart';
import 'package:sqflite_tutorial/pages/home_page.dart' show HomePage;

void main (){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white
      ),
      home: HomePage(),
    );
  }
}
