import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  Future<void> signInEmailOtp(String email) async {
    await Supabase.instance.client.auth.signInWithOtp(email: email);
  }

  Future<void> signInPhoneOtp(String phone) async {
    await Supabase.instance.client.auth.signInWithOtp(phone: phone);
  }

  Future<void> signUpWithEmail(
    String email,
    String phone,
    String fullName,
  ) async {
    await Supabase.instance.client.auth.signInWithOtp(
      email: email,
      data: {'full_name': fullName, 'phone': phone},
    );
  }

  Future<void> signOut() async {
    await Supabase.instance.client.auth.signOut();
  }
}
