import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:kmk/features/auth/data/models/login_response_model.dart';
import 'package:kmk/features/auth/data/models/user_access_model.dart';
import 'package:kmk/features/auth/data/models/user_model.dart';
import 'package:kmk/features/auth/domain/entities/user_access_entity.dart';
import 'package:kmk/features/auth/domain/entities/user_entity.dart';
import 'package:kmk/features/auth/domain/usecases/login_usecase.dart';
import 'package:mocktail/mocktail.dart';

import '../../../fixtures/fixture_reader.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AuthRemoteDataSourcesImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = AuthRemoteDataSourcesImpl(client: mockDio);
  });

  group('login remote data sources test', () {
    const params = LoginUseCaseParams(
      userId: 'test_user',
      password: 'test_password',
      rememberMe: true,
    );

    test('should return LoginResponseModel when request status code is 200',
        () async {
      // arrange
      final jsonString = fixtureReader('auth/datasources/success_login.json');
      final json = jsonDecode(jsonString);
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: json,
          statusCode: 200,
        ),
      );

      // act
      final result = await dataSource.login(params);

      // assert
      expect(result, isA<LoginResponseModel>());
      expect(result.accessToken, isA<String>());
      expect(result.user, isA<UserEntity>());
      expect(result.user, isNot(isA<UserModel>()));
    });

    test('should throw ServerException when request status code is not 200',
        () async {
      // arrange
      when(() => mockDio.post(any(), data: any(named: 'data'))).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          response: Response(
            requestOptions: RequestOptions(),
            data: {'message': 'Unauthorized'},
            statusCode: 401,
          ),
        ),
      );

      // act
      final result = dataSource.login(params);

      // assert
      await expectLater(result, throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when an unexpected error occurs',
        () async {
      // arrange
      when(() => mockDio.post(any(), data: any(named: 'data')))
          .thenThrow(const InternalException());

      // act
      final result = dataSource.login(params);

      // assert
      await expectLater(result, throwsA(isA<InternalException>()));
    });
  });

  group('fetch user access remote data sources test', () {
    test('should return UserAccessEntity when request status code is 200',
        () async {
      // arrange
      final jsonString = fixtureReader('auth/datasources/success_auth.json');
      final json = jsonDecode(jsonString);
      when(() => mockDio.post(any())).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(),
          data: json,
          statusCode: 200,
        ),
      );

      // act
      final result = await dataSource.fetchUserAccess();

      // assert
      expect(result, isA<UserAccessEntity>());
      expect(result, isNot(isA<UserAccessModel>()));
    });

    test('should throw ServerException when request status code is not 200',
        () async {
      // arrange
      when(() => mockDio.post(any())).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          response: Response(
            requestOptions: RequestOptions(),
            data: {'message': 'Unauthorized'},
            statusCode: 401,
          ),
        ),
      );

      // act
      final result = dataSource.fetchUserAccess();

      // assert
      await expectLater(result, throwsA(isA<ServerException>()));
    });

    test('should throw InternalException when an unexpected error occurs',
        () async {
      // arrange
      when(() => mockDio.post(any())).thenThrow(const InternalException());

      // act
      final result = dataSource.fetchUserAccess();

      // assert
      await expectLater(result, throwsA(isA<InternalException>()));
    });
  });
}
