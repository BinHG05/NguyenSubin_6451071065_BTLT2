import 'package:flutter/material.dart';

class MenuItem {
  final String name;
  final Widget icon;

  MenuItem({required this.name, required this.icon});
}

class MenuCategory {
  final String title;
  final List<MenuItem> items;
  bool isExpanded;

  MenuCategory({
    required this.title,
    required this.items,
    this.isExpanded = false,
  });
}
