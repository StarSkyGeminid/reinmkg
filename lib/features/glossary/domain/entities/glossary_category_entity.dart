import 'package:equatable/equatable.dart';

import 'glossary_term_entity.dart';

class GlossaryCategoryEntity extends Equatable {
  final String id;
  final String nameEn;
  final String nameId;
  final List<GlossaryTermEntity> terms;

  const GlossaryCategoryEntity({
    required this.id,
    required this.nameEn,
    required this.nameId,
    required this.terms,
  });

  @override
  List<Object?> get props => [id, nameEn, nameId, terms];
}
