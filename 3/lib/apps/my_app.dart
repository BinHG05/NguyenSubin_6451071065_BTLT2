import 'package:flutter/material.dart';
import '../views/news_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bai 3',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const NewsView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
