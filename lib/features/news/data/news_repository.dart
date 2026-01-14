import 'package:news_manager_app/features/news/data/models/article.dart';
import 'package:news_manager_app/features/news/data/news_api_service.dart';

class NewsRepository {
  final NewsApiService api;

  NewsRepository(this.api);

  Future<List<Article>> fetchNews() async {
    final response = await api.getTopHeadlines(
      'general',
      'en',
      'us',
      10,
      'c5d94eb2a6e295c04431dc20b1774ef9',
    );
    return response.articles;
  }
}
