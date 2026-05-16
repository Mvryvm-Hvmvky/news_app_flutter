import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/custom_category_card.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: GridView.builder(
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) =>
            CustomCategoryCard(category: CategoryModel.categories[index]),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      title: Text(
        "News Categories",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 240, 24, 9),
          fontSize: 30,
        ),
      ),
      centerTitle: true,
    );
  }
}

 /*
Categories:
business
entertainment
health
science
sports
technology
*/
