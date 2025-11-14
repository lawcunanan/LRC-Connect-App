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

import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;

Future<String?> speechTotext() async {
  final speech = stt.SpeechToText();
  bool available = await speech.initialize(
    onError: (error) => debugPrint("Speech recognition error: $error"),
    debugLogging: false,
  );

  if (!available) return null;

  String recognizedText = "";
  final completer = Completer<String?>();

  speech.listen(
    onResult: (result) {
      recognizedText = result.recognizedWords;
      if (result.finalResult) {
        speech.stop();
        if (!completer.isCompleted) {
          completer.complete(recognizedText);
        }
      }
    },
    localeId: "en-US",
    listenMode: stt.ListenMode.dictation,
    listenFor: const Duration(seconds: 30),
    pauseFor: const Duration(seconds: 2),
    partialResults: false,
    cancelOnError: true,
  );

  // Timeout safeguard
  Timer(const Duration(seconds: 32), () {
    if (!completer.isCompleted) {
      speech.stop();
      completer.complete(recognizedText.isEmpty ? null : recognizedText);
    }
  });

  return completer.future;
}
