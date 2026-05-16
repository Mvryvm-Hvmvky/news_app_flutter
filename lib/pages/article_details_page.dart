import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class ArticleDetailsPage extends StatelessWidget {
  final ArticleModel article;
  const ArticleDetailsPage({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(7),
                      child: Image.network(
                        article.urlToImage,
                        height: 150,
                        width: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(Icons.image),
                      ),
                    ),
                  ),
                ),
                Text(article.title),
                Text('Published by: ${article.author}'),
                Center(
                  child: Text(
                    'Description:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(article.description),
                Center(
                  child: Text(
                    'The article:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(article.content),
                SizedBox(height: 20,)
              ],
            ),
          ),
        ),
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      title: Text(
        'Article Details',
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
