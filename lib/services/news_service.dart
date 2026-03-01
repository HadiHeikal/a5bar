import 'package:dio/dio.dart';
import '../models/articleModel.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);

  Future<List<ArticleModel>> getNews({required String category}) async {
    try {
      final response = await dio.get(
        'https://newsapi.org/v2/top-headlines?apiKey=442f7ba7260d4fc0ad57c4cc676e3654&category=${category}',
      );
      List<dynamic> articles = response.data['articles'];
      List<ArticleModel> articlesList = [];
      for (var article in articles) {
        articlesList.add(
          ArticleModel.fromJson(article),
        );
      }
      return articlesList;
    } catch (e) {
      return [];
    }
  }
}
