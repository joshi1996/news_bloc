import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:news_app/app/news_app.dart';
import 'package:news_app/dependancy_inection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.white,
      statusBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  DiLocator.registorDi();
  runApp(const NewsApp());
}
