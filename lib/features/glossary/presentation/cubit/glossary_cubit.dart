import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/entities.dart';
import '../../domain/usecases/usecases.dart';

part 'glossary_state.dart';

class GlossaryCubit extends Cubit<GlossaryState> {
  final GetGlossaryUsecase _getGlossaryUsecase;
  final SearchGlossaryUsecase _searchGlossaryUsecase;

  List<GlossaryCategoryEntity>? _categories;

  GlossaryCubit(
    this._getGlossaryUsecase,
    this._searchGlossaryUsecase,
  ) : super(GlossaryInitial());

  Future<void> load() async {
    emit(GlossaryLoading());

    try {
      _categories = await _getGlossaryUsecase.call();
      emit(GlossaryLoaded(categories: _categories!));
    } catch (e) {
      emit(GlossaryFailure(e.toString()));
    }
  }

  void search(String query) {
    if (_categories == null) return;

    if (query.isEmpty) {
      emit(GlossaryLoaded(categories: _categories!));
      return;
    }

    final results = _searchGlossaryUsecase.call(query, _categories!);
    emit(GlossaryLoaded(categories: _categories!, searchResults: results));
  }
}
