// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GalleryModelClass {
  final String imagePath;
  final String detail;
  final String style;
  GalleryModelClass({
    required this.imagePath,
    required this.detail,
    required this.style,
  });

  GalleryModelClass copyWith({
    String? imagePath,
    String? detail,
    String? style,
  }) {
    return GalleryModelClass(
      imagePath: imagePath ?? this.imagePath,
      detail: detail ?? this.detail,
      style: style ?? this.style,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'imagePath': imagePath,
      'detail': detail,
      'style': style,
    };
  }

  factory GalleryModelClass.fromMap(Map<String, dynamic> map) {
    return GalleryModelClass(
      imagePath: map['imagePath'] as String,
      detail: map['detail'] as String,
      style: map['style'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GalleryModelClass.fromJson(String source) =>
      GalleryModelClass.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'GalleryModel(imagePath: $imagePath, detail: $detail, style: $style)';

  @override
  bool operator ==(covariant GalleryModelClass other) {
    if (identical(this, other)) return true;

    return other.imagePath == imagePath &&
        other.detail == detail &&
        other.style == style;
  }

  @override
  int get hashCode => imagePath.hashCode ^ detail.hashCode ^ style.hashCode;
}
