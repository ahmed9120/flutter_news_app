import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:news_app/network/api_requests.dart';

import '../../../core/constants/app_assets.dart';
import '../models/article_data_model.dart';
import '../models/category_date.dart';
import '../models/source_data_model.dart';

class HomeViewModel extends ChangeNotifier{
  List<CategoryData> categoryList=[
    CategoryData(id: "general", title: "general", image: AppAssets.general_img),
    CategoryData(id: "business", title: "business", image: AppAssets.business_img),
    CategoryData(id: "sports", title: "sports", image: AppAssets.sport_img),
    CategoryData(id: "technology", title: "technology", image: AppAssets.technology_img),
    CategoryData(id: "entertainment", title: "entertainment", image: AppAssets.entertainment_img),
    CategoryData(id: "health", title: "health", image: AppAssets.health_img),
    CategoryData(id: "science", title: "science", image: AppAssets.science_img),
  ];
  CategoryData? _selectedCategory;
  CategoryData? get selectedCategory=>_selectedCategory;
  void onClickedOnCategory([CategoryData? categoryData]){
      _selectedCategory=categoryData;
      if(categoryData==null){
        _currentTabIndex=0;
        _articlesList=[];
        _sourcesList =[];
      }
      notifyListeners();
  }

  ////////////////////////////////

  List<SourceDetailsModel> _sourcesList =[];
  List<SourceDetailsModel> get sourcesList=>_sourcesList;
  int _currentTabIndex=0;
  int get currentTabIndex=>_currentTabIndex;
  void changeTabIndex(int index){
    _currentTabIndex=index;
    getArticles(_sourcesList[index].id);
    notifyListeners();
  }
  Future<void> getSources()async{
    try{
      _sourcesList = await ApiRequests.getSources(_selectedCategory!.id);
      notifyListeners();
    }catch(e){
      throw e;
    }
  }

  //////////////////////////////////////

  List<ArticleDetailsModel> _articlesList=[];
  List<ArticleDetailsModel> get articlesList=>_articlesList;

  Future<void> getArticles(String sourceId)async{
    try{
      _articlesList= await ApiRequests.getArticles(sourceId);
      notifyListeners();
    }catch(e){
      throw e;
    }
  }

  //////////////////////////////////////

  onSearchClick(BuildContext context){
    if(_selectedCategory==null){
      return;
    }

  }

}