import 'package:flutter/material.dart';
import 'package:news_app/pages/profile_page.dart';
import 'package:news_app/providers/articles_provider.dart';
import 'package:news_app/widgets/custom_card.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  final String category;
  const HomePage({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    var provider = context.read<ArticlesProvider>();
    return Scaffold(
      appBar: _appBar(context),
      body: Consumer<ArticlesProvider>(
        builder: (context, value, child) {
          var articlesModel = value.articlesModel;
          if (articlesModel == null) {
            provider.getArticles(category: category);
            return const Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: provider.articlesModel?.articles.length,
              itemBuilder: (context, index) {
                var article = provider.articlesModel!.articles[index];
                return CustomCard(article: article);
              },
            );
          }
        },
      ),
    );
  }

  AppBar _appBar(BuildContext context) {
    return AppBar(
      actions: [
        IconButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProfilePage()),
          ),
          icon: Icon(Icons.account_circle),
        ),
      ],
      title: Text(
        'News',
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
