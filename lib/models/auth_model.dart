import 'package:news_app/models/user_model.dart';

class AuthModel {
  final bool status;
  final String message;
  final UserModel? user;
  AuthModel({required this.status, required this.message, this.user});

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      status: json['statusCode'] ?? 0,
      message: json['message'] ?? 'None',
      user: UserModel(
        name: json['user']['name'] ?? 'None',
        email: json['user']['email'] ?? 'None',
        phoneNumber: json['user']['phoneNumber'] ?? 'None',
      ),
    );
  }
}
