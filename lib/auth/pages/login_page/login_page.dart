import 'package:flutter/material.dart';
import 'package:lotus_mobile_app/auth/services/auth_service.dart';

import '../../../UI/buttonPrime.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  bool isEmpty = true;

  void onPressed() {
    AuthService().signInEmailOtp(emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(decoration: BoxDecoration(color: Color(0xFF08ABCA))),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 40),
                child: ListTile(
                  title: Text(
                    "Sign In to your account",
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    "Enter your phone number and we'll send you a one-time password (OTP) for verification.",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: screenHeight * 0.05,
                      horizontal: screenWidth * 0.05,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(30),
                        topLeft: Radius.circular(30),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextField(
                          controller: emailController,
                          onChanged: (value) {
                            setState(() {
                              isEmpty = value.isEmpty;
                            });
                          },
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderSide: BorderSide(width: 1),
                            ),
                            labelText: 'Your Email',
                          ),
                        ),
                        buttonPrimary(screenWidth, isEmpty, onPressed),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
