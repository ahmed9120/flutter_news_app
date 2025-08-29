import 'package:flutter/material.dart';
import 'package:news_app/modules/search_article/view_model/search_view_model.dart';

import '../../../network/api_requests.dart';
import '../../home/models/article_data_model.dart';

class SearchViewModel extends ChangeNotifier {
  List<ArticleDetailsModel> _articlesList = [];
  List<ArticleDetailsModel> get articlesList => _articlesList;

  Future<void> getSearchArticles(String searchQuery) async {
    try {
      _articlesList = await ApiRequests.getSearchedArticles(searchQuery);
      notifyListeners();
    } catch (e) {
      throw e;
    }
  }

  onFiledSubmit(String searchQuery){
    getSearchArticles(searchQuery);
  }
}


