import 'package:flutter/material.dart';
import 'package:news_app/data/repositories_impl/sources_repository_impl.dart';
import 'package:news_app/models/category_model.dart';
import '../../../data/api/api_service.dart';
import '../../../data/api/models/sources_response/Source.dart';
import '../../../repositories/source_repository.dart';

class SourcesViewModel extends ChangeNotifier{
  SourceRepository sourceRepository;
  SourcesViewModel({required this.sourceRepository});

  bool isLoading = false;
  String errorMessage = "";
  List<Source> sources = [];

  Future<void> loadSources(CategoryModel category)async{
    isLoading = true;
    notifyListeners();
    var result  = await sourceRepository.getSources(category);
    isLoading  = false;
    notifyListeners();
    result.fold((message){
      errorMessage = message;
    }, (sourcesList){
      sources = sourcesList;
    });
    notifyListeners();
  }

}