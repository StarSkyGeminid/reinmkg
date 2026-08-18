import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../datasources/local/local_glossary_service.dart';

class GlossaryRepositoryImpl implements GlossaryRepository {
  final LocalGlossaryService _localGlossaryService;

  GlossaryRepositoryImpl(this._localGlossaryService);

  @override
  Future<List<GlossaryCategoryEntity>> getGlossary() async {
    return await _localGlossaryService.getGlossary();
  }

  @override
  List<GlossaryTermEntity> search(
    String query,
    List<GlossaryCategoryEntity> categories,
  ) {
    final q = query.toLowerCase();

    return categories
        .expand((c) => c.terms)
        .where((t) =>
            t.termEn.toLowerCase().contains(q) ||
            t.termId.toLowerCase().contains(q) ||
            t.definitionEn.toLowerCase().contains(q) ||
            t.definitionId.toLowerCase().contains(q))
        .toList();
  }
}
