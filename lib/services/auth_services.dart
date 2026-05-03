import 'package:dio/dio.dart';
import 'package:news_app/models/auth_model.dart';

class AuthServices {
  static final _dio = Dio();
  static const String _baseUrl =
      'https://librarysystemflutterteam.runasp.net/api/Registration';
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await _dio.post(
        '$_baseUrl/SignIn',
        data: {"email": email, "password": password},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }

  static Future<AuthModel> signUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber
  }) async {
    try {
      Response response = await _dio.post(
        '$_baseUrl/SignUp',
        data: {"email": email, "password": password, "name": name, "phoneNumber": phoneNumber},
      );
      return AuthModel.fromJson(response.data);
    } on DioException catch (dioEx) {
      throw Exception(dioEx.message);
    } catch (ex) {
      throw Exception(ex);
    }
  }
}
