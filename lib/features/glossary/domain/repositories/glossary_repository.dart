import '../entities/entities.dart';

abstract class GlossaryRepository {
  Future<List<GlossaryCategoryEntity>> getGlossary();

  List<GlossaryTermEntity> search(String query, List<GlossaryCategoryEntity> categories);
}
