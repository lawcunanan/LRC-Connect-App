// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Add this import
import 'package:encrypt/encrypt.dart' as encrypt;

Future<String?> secureText(
  String? type,
  String? text,
) async {
  if (text == null || type == null) return null;

  final key =
      encrypt.Key.fromUtf8('12345678901234567890123456789012'); // 32 chars
  final iv = encrypt.IV.fromUtf8('1234567890123456'); // 16 chars

  final encrypter = encrypt.Encrypter(
    encrypt.AES(
      key,
      mode: encrypt.AESMode.cbc, // Force CBC
      padding: 'PKCS7', // Force PKCS7 padding
    ),
  );

  if (type.toLowerCase() == 'encrypt') {
    return encrypter.encrypt(text, iv: iv).base64;
  } else if (type.toLowerCase() == 'decrypt') {
    try {
      return encrypter.decrypt64(text, iv: iv);
    } catch (e) {
      return 'Decryption error';
    }
  }

  return null;
}
