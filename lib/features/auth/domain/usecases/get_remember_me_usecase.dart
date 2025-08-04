import 'package:kmk/features/auth/domain/repository/auth_repository.dart';

class GetRememberMeUseCase {
  final AuthRepository authRepository;

  const GetRememberMeUseCase({required this.authRepository});

  bool? call() {
    return authRepository.getRememberMe();
  }
}
