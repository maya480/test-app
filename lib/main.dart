import 'package:flutter/material.dart';
import 'package:test_app/models/articles_model.dart';
// import 'package:test_app/models/news_model.dart';
import 'package:test_app/pages/news_page.dart';
import 'package:test_app/services/api_news.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NewsListPage(),
    
    );
  }
}
