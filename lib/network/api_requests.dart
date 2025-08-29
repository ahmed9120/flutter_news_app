import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:news_app/core/enum/status_keys.dart';
import 'package:news_app/network/api_constants.dart';
import 'package:news_app/network/end_points.dart';

import '../modules/home/models/article_data_model.dart';
import '../modules/home/models/source_data_model.dart';

abstract class ApiRequests {
  static Future<List<SourceDetailsModel>> getSources(String category) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "category": category,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getSources, queryParameters),
      );

      var data = jsonDecode(response.body);
      SourceDataModel sourceDataModel;
      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        sourceDataModel = SourceDataModel.fromMap(data);
        return sourceDataModel.sources;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<List<ArticleDetailsModel>> getArticles(String sourceId) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "sources": sourceId,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getArticles, queryParameters),
      );

      var data = jsonDecode(response.body);
      ArticleDataModel articleDataModel;
      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        articleDataModel = ArticleDataModel.fromMap(data);
        return articleDataModel.articles ??[];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
  static Future<List<ArticleDetailsModel>> getSearchedArticles(String searchQuery) async {
    try {
      Map<String, dynamic> queryParameters = {
        "q": searchQuery,
        "apiKey": ApiConstants.apiKey,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getArticles, queryParameters),
      );

      var data = jsonDecode(response.body);
      ArticleDataModel articleDataModel;
      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        articleDataModel = ArticleDataModel.fromMap(data);
        return articleDataModel.articles ??[];
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}

//Uri.parse("https://newsapi.org/v2/top-headlines/sources?apiKey=${ApiConstants.apiKey}&category=$category")
