import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/pages/article_details_page.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key, required this.article});

  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ArticleDetailsPage(article: article),
        ),
      ),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(article.urlToImage),
            onBackgroundImageError: (_, __) {},
            child: article.urlToImage.isEmpty ? Icon(Icons.image) : null,
          ),
          title: Text(article.title),
          subtitle: Text('Auther: ${article.author}'),
          trailing: Text(article.publishedAt, style: TextStyle(fontSize: 10)),
        ),
      ),
    );
  }
}
