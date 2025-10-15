import 'dart:convert';
import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../configs/constants/hive_box.dart';
import '../hive/hive_registrar.g.dart';

class HiveService {
  static const _secureStorage = FlutterSecureStorage();
  static const _encryptionKeyName = 'tokenAccessEncryptionKey';

  static Future<void> init() async {
    // Init hive
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapters();

    // Open normal box
    await Hive.openBox(HiveBox.employeeBox);
    await Hive.openBox(HiveBox.userBox);
    await Hive.openBox(HiveBox.dashboardBox);
    await Hive.openBox(HiveBox.manufacturingBox);
    await Hive.openBox(HiveBox.customerPromiseBox);
    await Hive.openBox(HiveBox.healthSafetyBox);
    await Hive.openBox(HiveBox.thresholdBox);

    // Open encrypted box
    await _openEncryptedBox(HiveBox.accessTokenBox);
  }

  static Future<void> _openEncryptedBox(String boxName) async {
    final containsKey = await _secureStorage.containsKey(
      key: _encryptionKeyName,
    );

    if (!containsKey) {
      final key = Hive.generateSecureKey();
      await _secureStorage.write(
        key: _encryptionKeyName,
        value: base64UrlEncode(key),
      );
    }

    final encodedKey = await _secureStorage.read(key: _encryptionKeyName);
    if (encodedKey == null) throw Exception('Encryption key missing');

    final encryptionKey = base64Url.decode(encodedKey);
    log('encryptionKey (decoded): $encryptionKey');

    await Hive.openBox(boxName, encryptionCipher: HiveAesCipher(encryptionKey));
  }
}
