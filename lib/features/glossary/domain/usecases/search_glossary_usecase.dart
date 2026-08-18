import '../entities/entities.dart';
import '../repositories/repositories.dart';

class SearchGlossaryUsecase {
  final GlossaryRepository repository;

  SearchGlossaryUsecase(this.repository);

  List<GlossaryTermEntity> call(
    String query,
    List<GlossaryCategoryEntity> categories,
  ) {
    return repository.search(query, categories);
  }
}
