import 'dart:convert';

// import 'dart:convert';

// // ignore_for_file: public_member_api_docs, sort_constructors_first
//  class ArticlesModel {
//   String sourceName;
//   String author;
//   String title;
//   String description;
//   String url;
//   String urlToImage;
//   String publishedAt;
//   String content;
//   ArticlesModel({
//     required this.sourceName,
//     required this.author,
//     required this.title,
//     required this.description,
//     required this.url,
//     required this.urlToImage,
//     required this.publishedAt,
//     required this.content,
//   });

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'source': sourceName,
//       'author': author,
//       'title': title,
//       'description': description,
//       'url': url,
//       'urlToImage': urlToImage,
//       'publishedAt': publishedAt,
//       'content': content,
//     };
//   }

//   factory ArticlesModel.fromMap(Map<String, dynamic> map) {
//     return ArticlesModel(
//       sourceName: map['source'] != null?map['source']['name']:null,
//       author: map['author'] as String,
//       title: map['title'] as String,
//       description: map['description'] as String,
//       url: map['url'] as String,
//       urlToImage: map['urlToImage'] as String,
//       publishedAt: map['publishedAt'] as String,
//       content: map['content'] as String,
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory ArticlesModel.fromJson(String source) => ArticlesModel.fromMap(json.decode(source) as Map<String, dynamic>);
// }
// To parse this JSON data, do
//
//     final articlesModel = articlesModelFromJson(jsonString);

class ArticlesModel {
  String title;
  String urlToImage;
  String description;
  ArticlesModel({
    required this.title,
    required this.urlToImage,
    required this.description,
  });


  Map<String, dynamic> tojson() {
    return <String, dynamic>{
      'title': title,
      'urlToImage': urlToImage,
      'description': description,
    };
  }

  factory ArticlesModel.fromjson(Map<String, dynamic> json) {
    return ArticlesModel(
      title: json['title'] as String,
      urlToImage: json['urlToImage'] as String,
      description: json['description'] as String,
    );
  }

}
