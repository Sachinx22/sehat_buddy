import 'package:flutter_tts/flutter_tts.dart';

class VoiceModule {
  final FlutterTts _voice = FlutterTts();

  // Initialize voice
  Future<void> initialize() async {
    await _voice.setSpeechRate(0.5);
    await _voice.setVolume(1.0);
    await _voice.setPitch(1.0);
  }

  // Speak text
  Future<void> speak(String text) async {
    if (text.isEmpty) return;

    await _voice.stop();
    await _voice.speak(text);
  }

  // Stop voice
  Future<void> stop() async {
    await _voice.stop();
  }

  // Pause voice
  Future<void> pause() async {
    await _voice.pause();
  }

  // Change language
  Future<void> setLanguage(String language) async {
    await _voice.setLanguage(language);
  }

  // Change speaking speed
  Future<void> setSpeed(double speed) async {
    await _voice.setSpeechRate(speed);
  }

  // Change voice pitch
  Future<void> setPitch(double pitch) async {
    await _voice.setPitch(pitch);
  }

  // Change volume
  Future<void> setVolume(double volume) async {
    await _voice.setVolume(volume);
  }
}
