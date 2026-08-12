import 'package:flutter/material.dart';
import 'package:g6news_app/features/nav_screen/view.dart';

import 'features/nav_screen/screens/home/home_screen.dart';
import 'features/nav_screen/search_screen/search_Screen.dart';
import 'features/search_results/search_result_screen.dart';





void main(){
  runApp(const MyApp());



}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: NavScreen()
    );
  }
}
