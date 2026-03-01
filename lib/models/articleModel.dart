class ArticleModel{
  String? title;
  String? subTitle;
  String? image;
  ArticleModel({required this.title, required this.subTitle, required this.image});

  // build object from Json data
  factory ArticleModel.fromJson(json){
    return ArticleModel(title:json['title'] , subTitle: json['description'], image: json['urlToImage']);
  }
}