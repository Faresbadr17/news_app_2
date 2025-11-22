import 'package:dartz/dartz.dart';

import 'package:news_app/data/api/models/article_response/Article.dart';

import 'package:news_app/data/api/models/sources_response/Source.dart';
import 'package:news_app/data/data_sources/articles_remote_data_source.dart';

import '../../repositories/articles_repository.dart';

class ArticlesRepositoryImpl implements ArticlesRepository{
  ArticlesRemoteDataSource articlesRemoteDataSource;
  ArticlesRepositoryImpl({required this.articlesRemoteDataSource});
  @override
  Future<Either<String, List<Article>>> getArticles(Source source) {
    return articlesRemoteDataSource.getArticles(source);

  }

}