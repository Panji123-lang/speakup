import 'dart:convert';
import 'dart:typed_data';
import 'package:cryptography/cryptography.dart';

class EncryptedPayload {
  const EncryptedPayload({
    required this.nonce,
    required this.ciphertext,
    required this.mac,
  });

  final String nonce;
  final String ciphertext;
  final String mac;
}

class EncryptionService {
  final AesGcm _algorithm = AesGcm.with256bits();

  Future<Uint8List> generateRandomKeyBytes() async {
    final key = await _algorithm.newSecretKey();
    final bytes = await key.extractBytes();
    return Uint8List.fromList(bytes);
  }

  Future<EncryptedPayload> encryptText(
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

    return EncryptedPayload(
      nonce: base64Encode(secretBox.nonce),
      ciphertext: base64Encode(secretBox.cipherText),
      mac: base64Encode(secretBox.mac.bytes),
    );
  }

  Future<String> decryptText(
    EncryptedPayload payload,
    List<int> keyBytes,
  ) async {
    final secretKey = SecretKey(keyBytes);
    final secretBox = SecretBox(
      base64Decode(payload.ciphertext),
      nonce: base64Decode(payload.nonce),
      mac: Mac(base64Decode(payload.mac)),
    );

    final clearBytes = await _algorithm.decrypt(
      secretBox,
      secretKey: secretKey,
    );
    return utf8.decode(clearBytes);
  }
}
