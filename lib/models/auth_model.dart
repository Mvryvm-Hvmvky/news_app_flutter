class AuthModel {
  final bool status;
  final String message;

  AuthModel({required this.status, required this.message});

  factory AuthModel.fromJson(Map<String, dynamic> json){
    return AuthModel(status: json['statusCode'] ?? 0, message: json['message'] ?? 'None');
  }
}