import 'package:dio/dio.dart';
import 'package:news_app/models/articles_model.dart';

class ArticlesServices {
  static final _dio = Dio();
  static Future<ArticlesModel> getArticles({required String category}) async {
    try {
      Response response = await _dio.get(
        'https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=a410b1724f84452c8df8a810efe34642',
      );
      return ArticlesModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }
}
