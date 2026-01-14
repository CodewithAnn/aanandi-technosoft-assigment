
import 'package:json_annotation/json_annotation.dart';
import 'package:news_manager_app/features/news/data/models/article.dart';

part 'news_response.g.dart';
@JsonSerializable()
class NewsResponse {
  final List<Article> articles;

  NewsResponse({required this.articles});

  factory NewsResponse.fromJson(Map<String, dynamic> json) =>
      _$NewsResponseFromJson(json);
}
