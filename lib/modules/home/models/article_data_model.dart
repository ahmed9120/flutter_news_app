class ArticleDataModel {
  final String status;
  final List<ArticleDetailsModel> articles;

  ArticleDataModel({
    required this.status,
    required this.articles,
  });


  factory ArticleDataModel.fromMap(Map<String, dynamic> map) {
    return ArticleDataModel(
      status: map['status'] as String,
      articles:
      (map['articles'] as List).map((data){
        return ArticleDetailsModel.fromMap(data);
      }).toList(),
    );
  }
}

//////////////////////////////////////
class ArticleDetailsModel {
  final String? articleSourceID;
  final String? articleSourceName;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;

  ArticleDetailsModel({
    required this.articleSourceID,
    required this.articleSourceName,
    required this.author,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
  });

  factory ArticleDetailsModel.fromMap(Map<String, dynamic> map) {
    return ArticleDetailsModel(
      articleSourceID: map['source']['id'],
      articleSourceName: map['source']['name'],
      author: map['author']?? "",
      title: map['title'],
      description: map['description']??"",
      url: map['url']??"",
      urlToImage: map['urlToImage'],
      publishedAt: map['publishedAt'],
    );
  }
}

//////////////////////////////////////////

