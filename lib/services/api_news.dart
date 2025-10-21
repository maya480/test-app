import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:test_app/models/articles_model.dart';
// import 'package:test_app/models/news_model.dart';

class ApiNews {
  // late Dio dio;

  Future<List<ArticlesModel?>> getnews() async {
    try {
      final res = await Dio().get(
        'https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=b9647e23c1a240bda16287ceef16b9f3',
      );
      final data = res.data;
      List articles = data['articles'];
      return articles.map((json) => ArticlesModel.fromjson(json)).toList();
      // List<ArticlesModel> article = [];
      // for (var i = 0; i < res.data; i++) {
      //   article.add(ArticlesModel.fromjson(res.data[i]));
      // }
      // return article;
    } catch (e) {
      print(e.toString());
    }
    return [];
  }
}
