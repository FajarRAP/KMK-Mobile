import 'dart:convert';

import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../../../core/configs/constants/hive_box.dart';
import '../../../../core/exceptions/exceptions.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<void> clearAllBoxes();
  Future<void> saveAccessToken(String accessToken);
  Future<void> saveRememberMe(bool rememberMe);
  Future<void> saveUser(UserEntity user);
  Future<String?> getAccessToken();
  Future<bool?> getRememberMe();
  Future<UserEntity?> getUser();
}

class AuthLocalDataSourceImpl extends AuthLocalDataSource {
  AuthLocalDataSourceImpl({required this.hive});

  final HiveInterface hive;

  @override
  Future<void> clearAllBoxes() async {
    try {
      // Clear access token box
      final accessTokenBox = hive.box(HiveBox.accessTokenBox);
      await accessTokenBox.clear();

      // Clear employee box
      final employeeBox = hive.box(HiveBox.employeeBox);
      await employeeBox.clear();

      // Clear user box
      final userBox = hive.box(HiveBox.userBox);
      await userBox.clear();

      // Clear data box
      final dataBox = Hive.box(HiveBox.dataBox);
      await dataBox.clear();

      // Clear threshold box
      final thresholdBox = Hive.box(HiveBox.thresholdBox);
      await thresholdBox.clear();

      // Clear theme box
      final themeBox = Hive.box(HiveBox.themeBox);
      await themeBox.clear();

      // Clear target box
      final targetBox = Hive.box(HiveBox.targetBox);
      await targetBox.clear();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> saveAccessToken(String accessToken) async {
    try {
      final accessTokenBox = hive.box(HiveBox.accessTokenBox);
      return await accessTokenBox.put(HiveBox.getAccessTokenKey, accessToken);
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> saveRememberMe(bool rememberMe) {
    try {
      final employeeBox = hive.box(HiveBox.employeeBox);
      return employeeBox.put(HiveBox.getRememberMeKey, rememberMe);
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<void> saveUser(UserEntity user) async {
    try {
      final userJson = UserModel.fromEntity(user).toJson();
      final userBox = hive.box(HiveBox.userBox);

      return userBox.put(HiveBox.getUserKey, jsonEncode(userJson));
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<String?> getAccessToken() async {
    try {
      final accessTokenBox = hive.box(HiveBox.accessTokenBox);
      final accessToken = accessTokenBox.get(HiveBox.getAccessTokenKey);

      if (accessToken == null) return null;

      return accessToken;
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<bool?> getRememberMe() async {
    try {
      final employeeBox = hive.box(HiveBox.employeeBox);
      final isRemembered = employeeBox.get(HiveBox.getRememberMeKey);

      if (isRemembered == null) return null;

      return isRemembered;
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }

  @override
  Future<UserEntity?> getUser() async {
    try {
      final userBox = hive.box(HiveBox.userBox);
      final userString = userBox.get(HiveBox.getUserKey);

      if (userString == null) return null;

      final userJson = jsonDecode(userString);
      return UserModel.fromLocalJson(userJson).toEntity();
    } catch (e) {
      throw CacheException(message: '$e');
    }
  }
}
