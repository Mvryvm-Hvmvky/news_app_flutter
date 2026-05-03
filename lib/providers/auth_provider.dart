import 'package:flutter/material.dart';
import 'package:news_app/models/auth_model.dart';
import 'package:news_app/services/auth_services.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? loginModel;
  AuthModel? signUpModel;

  Future<void> login({required String email, required String password}) async {
    loginModel = await AuthServices.login(email: email, password: password);
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
    required String phoneNumber,
  }) async {
    signUpModel = await AuthServices.signUp(
      email: email,
      password: password,
      name: name,
      phoneNumber: phoneNumber,
    );
  }
}
