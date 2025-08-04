import 'package:kmk/features/auth/domain/repository/auth_repository.dart';

class GetAccessTokenUseCase {
  final AuthRepository authRepository;

  GetAccessTokenUseCase({required this.authRepository});

  String? call() {
    return authRepository.getAccessToken();
  }
}
