
import 'package:flutter/material.dart';
import 'package:news_app/repositories/articles_repository.dart';

import '../../../data/api/api_service.dart';
import '../../../data/api/models/article_response/Article.dart';
import '../../../data/api/models/sources_response/Source.dart';


class ArticleViewModel extends ChangeNotifier{
  ArticlesRepository articlesRepository;
  ArticleViewModel({required this.articlesRepository});
  bool isLoading = false;
  String errorMessage = "";
  List<Article> articles = [];

  void loadArticles (Source source)async {
    isLoading = true;
    notifyListeners();
    var result = await articlesRepository.getArticles(source);
    isLoading = false;
    notifyListeners();
    result.fold((message){
      errorMessage = message;
    }, (articlesList){
      articles = articlesList;
    });
    notifyListeners();
  }

}