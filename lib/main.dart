import 'package:flutter/material.dart';
import 'package:song_chords/di/di.dart';
import 'package:song_chords/song_chords.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();

  FlutterError.onError = (details) {
    return talker.handle(details.exception, details.stack);
  };

  runApp(AppName());
}
