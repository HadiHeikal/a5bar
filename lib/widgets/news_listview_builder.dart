import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:a5bar/services/news_service.dart';
import 'package:a5bar/models/articleModel.dart';
import 'empty_section.dart';
import 'error_section.dart';
import 'loading_section.dart';
import 'newsListView.dart';

class NewsListViewBuilder extends StatefulWidget {
  final String category;

  const NewsListViewBuilder({super.key, required this.category});

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}

class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  late Future<List<ArticleModel>> _newsFuture;
  final NewsService _service = NewsService(Dio());

  @override
  void initState() {
    super.initState();
    _loadNews();
  }

  void _loadNews() {
    _newsFuture = _service.getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: _newsFuture,
      builder: (context, snapshot) {
        /// Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverToBoxAdapter(child: LoadingSection());
        }

        ///  Empty
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SliverToBoxAdapter(child: EmptySection());
        }

        ///  Error
        if (snapshot.hasError) {
          return SliverToBoxAdapter(child: ErrorSection(onRetry: _retry));
        }

        /// ✅ Success
        return RefreshIndicator(
          onRefresh: () async {
            _loadNews();
            setState(() {});
          },
          child: NewsListView(articles: snapshot.data!),
        );
      },
    );
  }

  void _retry() {
    setState(() {
      _loadNews();
    });
  }
}

/*
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:a5bar/services/news_service.dart';
import 'package:a5bar/models/articleModel.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'newsListView.dart';
import 'loading_section.dart';
class NewsListViewBuilder extends StatefulWidget {
  const NewsListViewBuilder({
    super.key,
  });

  @override
  State<NewsListViewBuilder> createState() => _NewsListViewBuilderState();
}


class _NewsListViewBuilderState extends State<NewsListViewBuilder> {
  List<ArticleModel> _articles = [];
  bool _isLoading = true;

  @override
  void initState()  {
    super.initState();
    getGeneralNews();
  }

  Future<void> getGeneralNews() async {
    final articles = await newsService(Dio()).getNews();
    setState(() {
      _articles = articles;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return SliverToBoxAdapter(
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width / 2,
            height: MediaQuery.of(context).size.height / 2,
            child: LoadingAnimationWidget.stretchedDots(
              color: Colors.amber,
              size: 100,
            ),
          ),
        ),
      );
    } else {
      return NewsListView(articles: _articles);
    }
  }
}

*/
