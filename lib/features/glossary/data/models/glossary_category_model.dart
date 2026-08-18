import 'dart:convert';

import '../../domain/entities/glossary_category_entity.dart';
import 'glossary_term_model.dart';

class GlossaryCategoryModel extends GlossaryCategoryEntity {
  const GlossaryCategoryModel({
    required super.id,
    required super.nameEn,
    required super.nameId,
    required super.terms,
  });

  factory GlossaryCategoryModel.fromJson(Map<String, dynamic> json) {
    return GlossaryCategoryModel(
      id: json['id'] as String,
      nameEn: json['name']['en'] as String,
      nameId: json['name']['id'] as String,
      terms: (json['terms'] as List)
          .map((e) => GlossaryTermModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

List<GlossaryCategoryModel> parseGlossaryCategories(String jsonString) {
  final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
  return (decoded['categories'] as List)
      .map((e) => GlossaryCategoryModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
