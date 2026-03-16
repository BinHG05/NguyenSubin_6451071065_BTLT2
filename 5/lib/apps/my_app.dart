import 'package:flutter/material.dart';
import '../views/category_menu_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bai 5',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CategoryMenuView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
