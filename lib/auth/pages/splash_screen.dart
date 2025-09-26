import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lotus_mobile_app/auth/pages/login_page/login_option.dart';
import 'package:lotus_mobile_app/auth/pages/welcome_page/welcome_page.dart';
import 'package:lotus_mobile_app/auth/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../home_page/pages/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _loading = true;
  bool _loggedIn = false;

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    await Future.delayed(const Duration(seconds: 1));
    final session = Supabase.instance.client.auth.currentSession;

    setState(() {
      _loading = false;
      _loggedIn = session != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        body: Center(
          child: Image(
            image: NetworkImage(
              'https://adnvbqzwmfqftefpivxx.supabase.co/storage/v1/object/public/images/Image.png',
            ),
          ),
        ),
      );
    }

    if (_loggedIn) {
      return const HomePage();
    } else {
      return const WelcomePage();
    }
  }
}
