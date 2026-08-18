import '../entities/entities.dart';
import '../repositories/repositories.dart';

class GetGlossaryUsecase {
  final GlossaryRepository repository;

  GetGlossaryUsecase(this.repository);

  Future<List<GlossaryCategoryEntity>> call() async {
    return await repository.getGlossary();
  }
}
