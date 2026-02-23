import 'dart:convert';

class HomeStylesModel {
  final String styleImagePath; 
  final String styleName;
  HomeStylesModel({
    required this.styleImagePath,
    required this.styleName,
  });
  

  HomeStylesModel copyWith({
    String? styleImagePath,
    String? styleName,
  }) {
    return HomeStylesModel(
      styleImagePath: styleImagePath ?? this.styleImagePath,
      styleName: styleName ?? this.styleName,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'styleImagePath': styleImagePath,
      'styleName': styleName,
    };
  }

  factory HomeStylesModel.fromMap(Map<String, dynamic> map) {
    return HomeStylesModel(
      styleImagePath: map['styleImagePath'] as String,
      styleName: map['styleName'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory HomeStylesModel.fromJson(String source) => HomeStylesModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'HomeStylesModel(styleImagePath: $styleImagePath, styleName: $styleName)';

  @override
  bool operator ==(covariant HomeStylesModel other) {
    if (identical(this, other)) return true;
  
    return 
      other.styleImagePath == styleImagePath &&
      other.styleName == styleName;
  }

  @override
  int get hashCode => styleImagePath.hashCode ^ styleName.hashCode;
}
