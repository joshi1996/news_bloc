import 'package:news_app/core/base/base_model.dart';

class NewsModel extends BaseModel {
  String? author;
  String? title;
  String? description;
  String? url;
  String? newsImageUrl;
  String? category;

  NewsModel({
    this.author,
    this.title,
    this.description,
    this.url,
    this.newsImageUrl,
    this.category,
  });

  @override
  NewsModel fromJson(Map<String, dynamic> json) {
    return NewsModel(
      author: json["author"],
      title: json["title"],
      description: json["description"],
      url: json["url"],
      newsImageUrl: json["urlToImage"],
      category: json["category"],
    );
  }
}
