import 'package:flutter/material.dart';
import '../widgets/categoriesListview.dart';
import '../widgets/news_listview_builder.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: RichText(
          text: TextSpan(
            text: 'A5bar',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.amber),
            children: [
              TextSpan(
                text: ' Cloud',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ],
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: CategoriesListView(),
          ),
          SliverToBoxAdapter(
            child: SizedBox(height: 30,),
          ),
          NewsListViewBuilder(category: 'general',),
        ],
      ),
    );
  }
}


