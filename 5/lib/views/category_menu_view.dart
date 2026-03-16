import 'package:flutter/material.dart';
import '../models/category.dart';
import '../utils/constants.dart';

class CategoryMenuView extends StatefulWidget {
  const CategoryMenuView({super.key});

  @override
  State<CategoryMenuView> createState() => _CategoryMenuViewState();
}

class _CategoryMenuViewState extends State<CategoryMenuView> {
  final List<MenuCategory> _data = [
    MenuCategory(
      title: 'Fruits',
      isExpanded: true,
      items: [
        MenuItem(name: 'Apple', icon: const Text('🍎', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Banana', icon: const Text('🍌', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Orange', icon: const Text('🍊', style: TextStyle(fontSize: 24))),
      ],
    ),
    MenuCategory(
      title: 'Vegetables',
      items: [
        MenuItem(name: 'Carrot', icon: const Text('🥕', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Broccoli', icon: const Text('🥦', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Tomato', icon: const Text('🍅', style: TextStyle(fontSize: 24))),
      ],
    ),
    MenuCategory(
      title: 'Drinks',
      items: [
        MenuItem(name: 'Coffee', icon: const Text('☕', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Juice', icon: const Text('🧃', style: TextStyle(fontSize: 24))),
        MenuItem(name: 'Milk', icon: const Text('🥛', style: TextStyle(fontSize: 24))),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Category Menu'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              width: double.infinity,
              color: Colors.grey[200],
              child: Text(
                Constants.mssv,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Expansion Menu',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Using ExpansionPanelList',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            ExpansionPanelList(
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  _data[index].isExpanded = isExpanded;
                });
              },
              children: _data.map<ExpansionPanel>((MenuCategory category) {
                return ExpansionPanel(
                  headerBuilder: (BuildContext context, bool isExpanded) {
                    return ListTile(
                      title: Text(category.title),
                    );
                  },
                  body: Column(
                    children: category.items.map((item) {
                      return ListTile(
                        leading: item.icon,
                        title: Text(item.name),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 32),
                      );
                    }).toList(),
                  ),
                  isExpanded: category.isExpanded,
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                ),
                child: const Text('StatefulWidget Management'),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
