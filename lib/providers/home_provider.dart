import 'package:flutter/material.dart';
import 'package:news_app/features/home/categories/categories_view.dart';
import 'package:news_app/features/home/resources/resources_view.dart';
import 'package:news_app/models/category_model.dart';

class HomeProvider extends ChangeNotifier {
  Widget homeView = CategoriesView();
  String title = "Home";

  void goToSourcesView (CategoryModel category) {
    homeView = ResourcesView(category: category,);
    title = category.title;
    notifyListeners();
  }
  void goToCategoriesView (BuildContext context) {
    homeView = CategoriesView();
    title = "Home";
    Navigator.pop(context);
    notifyListeners();
  }
}
