import 'package:flutter/material.dart';
import 'package:test_app/models/articles_model.dart';

import '../services/api_news.dart';

class NewsListPage extends StatelessWidget {
  // final List articlesModels = <ArticlesModel>[];

  NewsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // late ArticlesModel articlesModel;
    return Scaffold(
      appBar: AppBar(title: const Text("📰 الأخبار"), centerTitle: true),
      body: FutureBuilder(
        future: ApiNews().getnews(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          final articles = snapshot.data!;
          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              final article = articles[index];
              return ListTile(
                title: Text(article?.title ?? ''),
                leading: Image.network(article?.urlToImage ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}
