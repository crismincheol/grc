import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:grc/firebase_options.dart';
import 'package:grc/grc_app.dart';
import 'package:grc/state/app.state.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const GrcApp(),
    ),
  );
}
