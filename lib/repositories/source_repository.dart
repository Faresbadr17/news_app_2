import 'package:dartz/dartz.dart';
import 'package:news_app/models/category_model.dart';

import '../data/api/models/sources_response/Source.dart';

abstract class SourceRepository {
  Future<Either<String , List<Source>>> getSources (CategoryModel category) ;
}