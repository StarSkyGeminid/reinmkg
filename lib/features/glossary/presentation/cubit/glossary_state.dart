part of 'glossary_cubit.dart';

abstract class GlossaryState extends Equatable {
  const GlossaryState();

  @override
  List<Object> get props => [];
}

class GlossaryInitial extends GlossaryState {}

class GlossaryLoading extends GlossaryState {}

class GlossaryLoaded extends GlossaryState {
  final List<GlossaryCategoryEntity> categories;
  final List<GlossaryTermEntity>? searchResults;

  const GlossaryLoaded({
    required this.categories,
    this.searchResults,
  });

  bool get isSearching => searchResults != null;

  @override
  List<Object> get props => [categories, searchResults ?? []];
}

class GlossaryFailure extends GlossaryState {
  final String message;

  const GlossaryFailure(this.message);

  @override
  List<Object> get props => [message];
}
