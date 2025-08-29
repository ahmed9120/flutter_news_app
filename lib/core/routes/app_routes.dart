import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/modules/search_article/view/search_article_view.dart';

import '../../modules/home/view/home_view.dart';
import '../../modules/home/view/web_view_article.dart';
import '../../modules/splash/splash_view.dart';


abstract class AppRoutes{

  static Route<dynamic> onGenerateRoutes(RouteSettings settings){
    switch(settings.name){
      case PageRoutesName.initial:
        return MaterialPageRoute(builder: (_)=> const SplashView(), settings: settings);
      case PageRoutesName.home:
        return MaterialPageRoute(builder: (_)=> const HomeView(), settings: settings);
      case PageRoutesName.webView:
        return MaterialPageRoute(builder: (_)=> const WebViewArticle(), settings: settings);
      case PageRoutesName.searchArticle:
        return MaterialPageRoute(builder: (_)=> const SearchArticleView(), settings: settings);
      default:
        return MaterialPageRoute(builder: (_)=> const SplashView(), settings: settings);

    }
  }
}