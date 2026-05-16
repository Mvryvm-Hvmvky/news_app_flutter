import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final IconData icon;
  final Color color;

  CategoryModel({required this.name, required this.icon, required this.color});
  static List<CategoryModel> categories = [
    CategoryModel(name: 'Entertainment', icon: Icons.gamepad, color: Colors.limeAccent),
    CategoryModel(name: 'Business', icon: Icons.business, color: Colors.grey),
    CategoryModel(name: 'Health', icon: Icons.health_and_safety, color: Colors.lightGreenAccent),
    CategoryModel(name: 'Science', icon: Icons.science, color: Colors.deepOrangeAccent),
    CategoryModel(name: 'Sports', icon: Icons.sports, color: Colors.deepPurpleAccent),
    CategoryModel(name: 'Technology', icon: Icons.devices, color: Colors.blueAccent)
  ];
}
