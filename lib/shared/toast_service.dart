import 'package:flutter/material.dart';
import 'package:news_app/dependancy_inection.dart';

class ToastService {
  void errorToast(String message) {
    ScaffoldMessenger.of(appContext).showSnackBar(
      SnackBar(
        backgroundColor: Colors.deepOrange,
        behavior: SnackBarBehavior.floating,
        content: Text(message),
      ),
    );
  }

  void successToast(String message) {
    ScaffoldMessenger.of(appContext).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xff87cc6c),
        behavior: SnackBarBehavior.floating,
        content: Text(message),
      ),
    );
  }
}
