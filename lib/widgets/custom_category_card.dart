import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/pages/home_page.dart';
import 'package:news_app/providers/articles_provider.dart';
import 'package:provider/provider.dart';

class CustomCategoryCard extends StatelessWidget {
  final CategoryModel category;

  const CustomCategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<ArticlesProvider>();
    return GestureDetector(
      onTap: () {
        provider.getArticles(category: category.name.toLowerCase());
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                HomePage(category: category.name.toLowerCase()),
          ),
        );
      },
      child: Card(
        color: category.color,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(category.name),
            SizedBox(width: 20),
            Icon(category.icon),
          ],
        ),
      ),
    );
  }
}
