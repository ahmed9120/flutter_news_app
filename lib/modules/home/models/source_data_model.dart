class SourceDataModel {
  final String status;
  final List<SourceDetailsModel> sources;

  SourceDataModel({required this.status, required this.sources});

  factory SourceDataModel.fromMap(Map<String, dynamic> map)=>
    SourceDataModel(
      status: map['status'] as String,
      sources: (map['sources'] as List).map((data){
        return SourceDetailsModel.fromMap(data);
      }).toList(),
    );
  }

class SourceDetailsModel {
  final String id;
  final String name;
  final String description;
  final String url;
  final String category;
  final String language;
  final String country;

  SourceDetailsModel({
    required this.id,
    required this.name,
    required this.description,
    required this.url,
    required this.category,
    required this.language,
    required this.country,
  });


  factory SourceDetailsModel.fromMap(Map<String, dynamic> map) {
    return SourceDetailsModel(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      url: map['url'] as String,
      category: map['category'] as String,
      language: map['language'] as String,
      country: map['country'] as String,
    );
  }
}
