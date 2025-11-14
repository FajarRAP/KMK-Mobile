import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:kmk/core/configs/constants/hive_box.dart';
import 'package:kmk/core/exceptions/exceptions.dart';
import 'package:kmk/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:kmk/features/auth/data/models/user_access_model.dart';
import 'package:kmk/features/auth/data/models/user_model.dart';
import 'package:kmk/features/auth/domain/entities/user_entity.dart';
import 'package:mocktail/mocktail.dart';

import '../../../fixtures/fixture_reader.dart';

class MockHive extends Mock implements HiveInterface {}

class MockBox<T> extends Mock implements Box<T> {}

void main() {
  late MockHive mockHive;
  late MockBox mockBox;
  late AuthLocalDataSourceImpl dataSource;

  setUp(() {
    mockHive = MockHive();
    mockBox = MockBox();
    dataSource = AuthLocalDataSourceImpl(hive: mockHive);
  });

  group('clear all boxes local data sources test', () {
    test('should call hive box clear method when clear all boxes is called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.dataBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.thresholdBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.targetBox)).thenReturn(mockBox);
      when(() => mockHive.box(HiveBox.themeBox)).thenReturn(mockBox);
      when(() => mockBox.clear()).thenAnswer((_) async => 0);

      // act
      await dataSource.clearAllBoxes();

      // assert
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockHive.box(HiveBox.employeeBox)).called(1);
      verify(() => mockHive.box(HiveBox.userBox)).called(1);
      verify(() => mockHive.box(HiveBox.dataBox)).called(1);
      verify(() => mockHive.box(HiveBox.thresholdBox)).called(1);
      verify(() => mockHive.box(HiveBox.targetBox)).called(1);
      verify(() => mockHive.box(HiveBox.themeBox)).called(1);
      verify(() => mockBox.clear()).called(7);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    // need to be tested each different box
    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.clear()).thenThrow(Exception());

      // act
      final result = dataSource.clearAllBoxes;

      // assert
      await expectLater(() => result(), throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockBox.clear()).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('save access token local data sources test', () {
    const tAccessToken = 'access_token';

    test('should call hive box put method when save access token is called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenAnswer((_) async => {});

      // act
      await dataSource.saveAccessToken(tAccessToken);

      // assert
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockBox.put(HiveBox.getAccessTokenKey, any())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenThrow(Exception());

      // act
      final result = dataSource.saveAccessToken;

      // assert
      await expectLater(
          () => result(tAccessToken), throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockBox.put(HiveBox.getAccessTokenKey, any())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('save remember me local data sources test', () {
    const tRememberMe = false;

    test('should call hive box put method when save remember me is called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenAnswer((_) async => {});

      // act
      await dataSource.saveRememberMe(tRememberMe);

      // assert
      verify(() => mockHive.box(HiveBox.employeeBox)).called(1);
      verify(() => mockBox.put(HiveBox.getRememberMeKey, tRememberMe))
          .called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenThrow(Exception());

      // act
      final result = dataSource.saveRememberMe;

      // assert
      await expectLater(
          () => result(tRememberMe), throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.employeeBox)).called(1);
      verify(() => mockBox.put(HiveBox.getRememberMeKey, tRememberMe))
          .called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('save user local data sources test', () {
    const tUserAccessModel = UserAccessModel(
      production: false,
      settingRatio: false,
      fotp: false,
      ftt: false,
      concp: false,
      sustainability: false,
      miScore: false,
      accidents: false,
      nearmiss: false,
      compliance: false,
      costBudget: false,
    );

    const tUserModel = UserModel(
        organizationId: 'organizationId',
        companyType: 'companyType',
        employeeNumber: 'employeeNumber',
        employeeName: 'employeeName',
        departmentDetail: null,
        departmentName: null,
        jobName: null,
        levelName: null,
        profilePicture: null,
        sex: null,
        access: tUserAccessModel);

    test('should call hive box put method when save user is called', () async {
      // arrange

      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenAnswer((_) async => {});

      // act
      await dataSource.saveUser(tUserModel);

      // assert
      verify(() => mockHive.box(HiveBox.userBox)).called(1);
      verify(() => mockBox.put(HiveBox.getUserKey, any())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.put(any(), any())).thenThrow(Exception());

      // act
      final result = dataSource.saveUser(tUserModel);

      // assert
      await expectLater(result, throwsA(isA<Exception>()));
      verify(() => mockHive.box(HiveBox.userBox)).called(1);
      verify(() => mockBox.put(HiveBox.getUserKey, any())).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('get access token local data sources test', () {
    const tAccessToken = 'access_token';

    test('should return String when data is exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(tAccessToken);

      // act
      final result = await dataSource.getAccessToken();

      // assert
      expect(result, tAccessToken);
    });

    test('should return null when data is not exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(null);

      // act
      final result = await dataSource.getAccessToken();

      // assert
      expect(result, null);
    });

    test('should call hive box get method when get access token is called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn('access_token');

      // act
      await dataSource.getAccessToken();

      // assert
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockBox.get(HiveBox.getAccessTokenKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.accessTokenBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenThrow(Exception());

      // act
      final result = dataSource.getAccessToken;

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.accessTokenBox)).called(1);
      verify(() => mockBox.get(HiveBox.getAccessTokenKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('get remember me local data sources test', () {
    const tRememberMe = false;

    test('should return String when data is exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(tRememberMe);

      // act
      final result = await dataSource.getRememberMe();

      // assert
      expect(result, tRememberMe);
    });

    test('should return null when data is not exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(null);

      // act
      final result = await dataSource.getRememberMe();

      // assert
      expect(result, null);
    });
    test('should call hive box get method when get remember me is called',
        () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(true);

      // act
      await dataSource.getRememberMe();

      // assert
      verify(() => mockHive.box(HiveBox.employeeBox)).called(1);
      verify(() => mockBox.get(HiveBox.getRememberMeKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.employeeBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenThrow(Exception());

      // act
      final result = dataSource.getRememberMe;

      // assert
      expect(result, throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.employeeBox)).called(1);
      verify(() => mockBox.get(HiveBox.getRememberMeKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });

  group('get user local data sources test', () {
    final tUserString = fixtureReader('auth/models/user_local.json');

    test('should return String when data is exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(tUserString);

      // act
      final result = await dataSource.getUser();

      // assert
      expect(result, isA<UserEntity?>());
    });

    test('should return null when data is not exist', () async {
      // arrange
      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(null);

      // act
      final result = await dataSource.getUser();

      // assert
      expect(result, null);
    });

    test('should call hive box get method when get user is called', () async {
      // arrange

      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenReturn(tUserString);

      // act
      await dataSource.getUser();

      // assert
      verify(() => mockHive.box(HiveBox.userBox)).called(1);
      verify(() => mockBox.get(HiveBox.getUserKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });

    test('should throw CacheException when unexpected error occurs', () async {
      // arrange
      when(() => mockHive.box(HiveBox.userBox)).thenReturn(mockBox);
      when(() => mockBox.get(any())).thenThrow(Exception());

      // act
      final result = dataSource.getUser;

      // assert
      await expectLater(result, throwsA(isA<CacheException>()));
      verify(() => mockHive.box(HiveBox.userBox)).called(1);
      verify(() => mockBox.get(HiveBox.getUserKey)).called(1);
      verifyNoMoreInteractions(mockHive);
      verifyNoMoreInteractions(mockBox);
    });
  });
}
