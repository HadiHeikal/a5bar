import 'package:flutter/material.dart';
import '../models/articleModel.dart';
import 'newsTile.dart';

class NewsListView extends StatelessWidget {
  final List<ArticleModel> articles;
  NewsListView({required this.articles,super.key});
  @override
  Widget build(BuildContext context) {
    return SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: articles.length,
              (context,index){
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: NewsTile(article: articles[index],),
            );
          },
        ));
  }
}
