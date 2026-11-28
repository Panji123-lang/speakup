import 'dart:convert';
import 'package:cryptography/cryptography.dart';

class EncryptionService {
  final AesGcm _algorithm = AesGcm.with256bits();

  Future<List<int>> generateRandomKeyBytes() async {
    final key = await _algorithm.newSecretKey();
    return key.extractBytes();
  }

  Future> encryptText(
    String plainText,
    List<int> keyBytes,
  ) async {
    final secretKey = SecretKey(keyBytes);
    final nonce = _algorithm.newNonce();

    final secretBox = await _algorithm.encrypt(
      utf8.encode(plainText),
      secretKey: secretKey,
      nonce: nonce,
    );

    return {
      'nonce': base64Encode(secretBox.nonce),
      'ciphertext': base64Encode(secretBox.cipherText),
      'mac': base64Encode(secretBox.mac.bytes),
    };
  }

  Future<String> decryptText(
    Map<String, String> payload,
    List<int> keyBytes,
  ) async {
    final secretKey = SecretKey(keyBytes);
    final secretBox = SecretBox(
      base64Decode(payload['ciphertext']!),
      nonce: base64Decode(payload['nonce']!),
      mac: Mac(base64Decode(payload['mac']!)),
    );

    final clearBytes = await _algorithm.decrypt(
      secretBox,
      secretKey: secretKey,
    );
    return utf8.decode(clearBytes);
  }
}
