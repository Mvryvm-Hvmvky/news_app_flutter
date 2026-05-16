import 'package:news_app/models/article_model.dart';

class ArticlesModel {
  final List<ArticleModel> articles;

  ArticlesModel({required this.articles});
  factory ArticlesModel.fromJson(Map<String, dynamic> json) {
    List<ArticleModel> temp = json['articles'].map<ArticleModel>(
      (article) => ArticleModel(
        author: article['author'] ?? 'None',
        title: article['title'] ?? 'None',
        description: article['description'] ?? 'None',
        urlToImage: article['urlToImage'] ?? 'None',
        publishedAt: article['publishedAt'] ?? 'None',
        content: article['content'] ?? 'None',
      ),
    ).toList();
    return ArticlesModel(articles: temp);
  }
}
