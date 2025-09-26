import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'auth/pages/splash_screen.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://adnvbqzwmfqftefpivxx.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFkbnZicXp3bWZxZnRlZnBpdnh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc4NTMwODMsImV4cCI6MjA3MzQyOTA4M30.uLYNddWq-uc9Ngs1OEUPZF6ANGyZUkDzv7OHaHoZL20',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
