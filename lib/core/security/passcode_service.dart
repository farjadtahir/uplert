import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SecureKeyStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

class FlutterSecureKeyStore implements SecureKeyStore {
  FlutterSecureKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);
}

class InMemorySecureKeyStore implements SecureKeyStore {
  final Map<String, String> _values = {};

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;
}

/// Stores and verifies a device-local numeric passcode using PBKDF2-HMAC-SHA256.
class PasscodeService {
  PasscodeService({SecureKeyStore? store})
      : _store = store ?? FlutterSecureKeyStore();

  static const _hashKey = 'passcode_hash';
  static const _saltKey = 'passcode_salt';
  static const _lengthKey = 'passcode_length';
  static const _iterations = 100000;

  final SecureKeyStore _store;

  Future<bool> hasPasscode() async {
    final hash = await _store.read(_hashKey);
    return hash != null && hash.isNotEmpty;
  }

  Future<int> passcodeLength() async {
    final raw = await _store.read(_lengthKey);
    return int.tryParse(raw ?? '') ?? 6;
  }

  Future<void> setPasscode(String passcode) async {
    if (!_isValid(passcode)) {
      throw PasscodeFailure('Passcode must be 4 or 6 digits.');
    }
    final salt = _generateSalt();
    final hash = _deriveHash(passcode, salt);
    await _store.write(_saltKey, base64Encode(salt));
    await _store.write(_hashKey, base64Encode(hash));
    await _store.write(_lengthKey, passcode.length.toString());
  }

  Future<bool> verify(String passcode) async {
    if (!await hasPasscode()) return false;
    final saltRaw = await _store.read(_saltKey);
    final hashRaw = await _store.read(_hashKey);
    if (saltRaw == null || hashRaw == null) return false;

    final salt = base64Decode(saltRaw);
    final expected = base64Decode(hashRaw);
    final actual = _deriveHash(passcode, salt);
    if (expected.length != actual.length) return false;

    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected[i] ^ actual[i];
    }
    return diff == 0;
  }

  Future<void> clearPasscode() async {
    await _store.delete(_hashKey);
    await _store.delete(_saltKey);
    await _store.delete(_lengthKey);
  }

  Future<void> changePasscode(String current, String newPasscode) async {
    if (!await verify(current)) {
      throw PasscodeFailure('Incorrect passcode.');
    }
    await setPasscode(newPasscode);
  }

  bool _isValid(String passcode) {
    if (passcode.length != 4 && passcode.length != 6) return false;
    return RegExp(r'^\d+$').hasMatch(passcode);
  }

  List<int> _generateSalt() {
    final random = Random.secure();
    return List<int>.generate(16, (_) => random.nextInt(256));
  }

  List<int> _deriveHash(String passcode, List<int> salt) {
    final hmac = Hmac(sha256, utf8.encode(passcode));
    var block = hmac.convert(salt).bytes;
    for (var i = 1; i < _iterations; i++) {
      block = hmac.convert(block).bytes;
    }
    return block;
  }
}

class PasscodeFailure implements Exception {
  PasscodeFailure(this.message);
  final String message;

  @override
  String toString() => message;
}
