import 'dart:convert';
import 'dart:typed_data';
import 'package:pointycastle/export.dart';

class EncryptionService {
  static const String _keyString = String.fromEnvironment('DATA_ENCRYPTION_KEY');
  static bool get hasKey => _keyString.isNotEmpty;

  static dynamic decryptResponsePayload(dynamic payload) {
    if (_keyString.isEmpty) return payload;
    if (payload is Map && payload['_encrypted'] is String) {
      try {
        final decryptedJson = _decryptAes256GcmBase64(payload['_encrypted'] as String);
        return jsonDecode(decryptedJson);
      } catch (_) {
        return payload;
      }
    }
    return payload;
  }

  static String _decryptAes256GcmBase64(String encryptedBase64) {
    final keyBytes = _hexToBytes(_keyString);
    final raw = base64Decode(encryptedBase64);
    if (raw.length < 12 + 16) {
      throw FormatException('Invalid encrypted payload');
    }

    final iv = Uint8List.fromList(raw.sublist(0, 12));
    final authTag = Uint8List.fromList(raw.sublist(12, 28));
    final cipherText = Uint8List.fromList(raw.sublist(28));

    final cipherTextWithTag = Uint8List.fromList([...cipherText, ...authTag]);

    final cipher = GCMBlockCipher(AESEngine());
    final params = AEADParameters(KeyParameter(keyBytes), 128, iv, Uint8List(0));
    cipher.init(false, params);
    final plainBytes = cipher.process(cipherTextWithTag);
    return utf8.decode(plainBytes);
  }

  static Uint8List _hexToBytes(String hex) {
    final clean = hex.trim();
    if (clean.length % 2 != 0) {
      throw FormatException('Invalid hex');
    }
    final result = Uint8List(clean.length ~/ 2);
    for (int i = 0; i < clean.length; i += 2) {
      final byte = int.parse(clean.substring(i, i + 2), radix: 16);
      result[i ~/ 2] = byte;
    }
    return result;
  }
}
