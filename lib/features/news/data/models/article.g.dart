// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Article _$ArticleFromJson(Map<String, dynamic> json) => Article(
  title: json['title'] as String,
  description: json['description'] as String,
  image: json['image'] as String,
  publishedAt: json['publishedAt'] as String,
);

Map<String, dynamic> _$ArticleToJson(Article instance) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'image': instance.image,
  'publishedAt': instance.publishedAt,
};
