import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VoiceService {
  final FlutterTts flutterTts = FlutterTts();

  Future<void> speak({
    required String text,
    required String language,
  }) async {
    String languageCode;

    if (language == 'Hindi') {
      languageCode = 'hi-IN';
    } else if (language == 'Bengali') {
      languageCode = 'bn-IN';
    } else if (language == 'Odia') {
      languageCode = 'or-IN';
    } else {
      languageCode = 'en-IN';
    }

    try {
      await flutterTts.stop();

      await flutterTts.setLanguage(languageCode);

      await flutterTts.setSpeechRate(0.55);

      await flutterTts.setPitch(1.0);

      await flutterTts.speak(text);
    } catch (e) {
      print('Voice Error: $e');
    }
  }

  Future<void> stop() async {
    await flutterTts.stop();
  }
}