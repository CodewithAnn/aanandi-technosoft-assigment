import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'models/news_response.dart';

part 'news_api_service.g.dart';

@RestApi()
abstract class NewsApiService {
  factory NewsApiService(Dio dio) = _NewsApiService;

  @GET('top-headlines')
  Future<NewsResponse> getTopHeadlines(
    @Query('category') String category,
    @Query('lang') String lang,
    @Query('country') String country,
    @Query('max') int max,
    @Query('apikey') String apiKey,
  );
}
