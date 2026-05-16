import 'package:flutter/material.dart';
import 'package:news_app/models/articles_model.dart';
import 'package:news_app/services/articles_services.dart';

class ArticlesProvider extends ChangeNotifier{
  ArticlesModel? articlesModel;

  Future<void> getArticles({required String category}) async{
    articlesModel = await ArticlesServices.getArticles(category: category);
    notifyListeners();
  }
}