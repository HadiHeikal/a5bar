import 'package:flutter/material.dart';
import '../models/categoryModel.dart';
import 'category_card.dart';

class CategoriesListView extends StatelessWidget {
  CategoriesListView({super.key});
  final List<CategoryModel> categories = [
    CategoryModel(categoryName: 'sport', categoryImage: 'assets/sports.jpg'),
    CategoryModel(categoryName: 'entertainment', categoryImage: 'assets/entertaiment.jpg'),
    CategoryModel(categoryName: 'general', categoryImage: 'assets/general.jpg'),
    CategoryModel(categoryName: 'health', categoryImage: 'assets/health.jpg'),
    CategoryModel(categoryName: 'science', categoryImage: 'assets/science.jpg'),
    CategoryModel(categoryName: 'business', categoryImage: 'assets/business.jpg'),
    CategoryModel(categoryName: 'technology', categoryImage: 'assets/technology.jpg'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        itemCount: categories.length,
        itemBuilder: (context,index){
          return CategoryCard(category: categories[index]);
        },
        scrollDirection:Axis.horizontal ,
      ),
    );
  }
}
