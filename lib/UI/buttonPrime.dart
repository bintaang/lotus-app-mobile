import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

SizedBox buttonPrimary(
  double screenWidth,
  bool isEmpty,
  VoidCallback onPressed,
) {
  return SizedBox(
    width: double.infinity,
    child: ElevatedButton(
      onPressed: isEmpty ? null : onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: screenWidth * 0.05),
        elevation: 0,
        backgroundColor: isEmpty ? Colors.grey.shade400 : Color(0xFF08ABCA),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text('Login', style: TextStyle(fontSize: 18)),
    ),
  );
}
