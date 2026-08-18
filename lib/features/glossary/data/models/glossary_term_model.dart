import '../../domain/entities/glossary_term_entity.dart';

class GlossaryTermModel extends GlossaryTermEntity {
  const GlossaryTermModel({
    required super.termEn,
    required super.termId,
    required super.definitionEn,
    required super.definitionId,
  });

  factory GlossaryTermModel.fromJson(Map<String, dynamic> json) {
    return GlossaryTermModel(
      termEn: json['term']['en'] as String,
      termId: json['term']['id'] as String,
      definitionEn: json['definition']['en'] as String,
      definitionId: json['definition']['id'] as String,
    );
  }
}
