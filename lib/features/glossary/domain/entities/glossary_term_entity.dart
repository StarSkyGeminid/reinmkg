import 'package:equatable/equatable.dart';

class GlossaryTermEntity extends Equatable {
  final String termEn;
  final String termId;
  final String definitionEn;
  final String definitionId;

  const GlossaryTermEntity({
    required this.termEn,
    required this.termId,
    required this.definitionEn,
    required this.definitionId,
  });

  @override
  List<Object?> get props => [termEn, termId, definitionEn, definitionId];
}
