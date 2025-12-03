import '../../domain/entities/user_entity.dart';
import 'user_model.dart';

class LoginResponseModel {
  const LoginResponseModel({
    required this.accessToken,
    required this.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      accessToken: json['accessToken'],
      user: UserModel.fromJson(json).toEntity(),
    );
  }

  final String accessToken;
  final UserEntity user;
}
