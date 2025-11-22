import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;


import '../../models/category_model.dart';
import 'models/article_response/Article.dart';
import 'models/article_response/ArticleResponse.dart';
import 'models/sources_response/Source.dart';
import 'models/sources_response/SourcesResponse.dart';

class ApiService {
  //https://newsapi.org/v2/top-headlines/sources?apiKey=06fd0238e9884bf687c548d0c223f3b2
  static const String baseUrl = "newsapi.org";
  static const String sourcesEndPoint = "/v2/top-headlines/sources";
  static const String articlesEndPoint = "/v2/everything";
  static const String apiKey = "06fd0238e9884bf687c548d0c223f3b2";

   Future<Either<String, List<Source>>>getSources(CategoryModel category)async {
    var url = Uri.https(baseUrl, sourcesEndPoint, {
      "apiKey": apiKey,
      "category": category.id,
    });
    try{
      var serverResponse = await http.get(url);
      var json = jsonDecode(serverResponse.body);
      SourcesResponse sourcesResponse = SourcesResponse.fromJson(json);
      if (sourcesResponse.status == "error") {
        return left(sourcesResponse.message ?? '');
      } else {
        return right(sourcesResponse.sources ?? []);
      }
    }catch(exception){
      if(exception is SocketException){
        return left('No Internet connection 😑');
      }else if(exception is HttpException){
        return left("Couldn't find the post 😱");
      }else{
        return left("Bad response format 👎");
      }
    }

  }


   Future<Either<String, List<Article>>> getArticles(Source source)async{
    ///https://newsapi.org/v2/everything?q=bitcoin&apiKey=811d8ca53d0d4ff281843e66552efcee
    var url = Uri.https(baseUrl, articlesEndPoint,{
      "apiKey":apiKey,
      "sources":source.id,
    });
    try{
      var serverResponse = await http.get(url);

      var json = jsonDecode(serverResponse.body);
      ArticleResponse articlesResponse = ArticleResponse.fromJson(json);
      if (articlesResponse.status == 'error') {
        return left(articlesResponse.message ?? '');
      } else {
        return right(articlesResponse.articles ?? []);
      }
    }catch(exception){
      if(exception is SocketException){
        return left('No Internet connection 😑');
      }else if(exception is HttpException){
        return left("Couldn't find the post 😱");
      }else{
        return left("Bad response format 👎");
      }
    }
  }
}