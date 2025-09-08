import 'package:kmk/features/auth/domain/repository/auth_repository.dart';

class GetUserOrgId {
  final AuthRepository authRepository;

  GetUserOrgId({required this.authRepository});

  String? call() {
    return authRepository.getOrganizationIdFromLocal();
  }
}
