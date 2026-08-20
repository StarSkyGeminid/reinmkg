import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reinmkg/core/localization/l10n/generated/strings.dart';
import 'package:reinmkg/features/general/settings/presentation/cubit/settings_cubit.dart';

import '../../domain/entities/entities.dart';
import '../cubit/cubit.dart';
import 'glossary_detail_page.dart';

class GlossaryPage extends StatefulWidget {
  const GlossaryPage({super.key});

  @override
  State<GlossaryPage> createState() => _GlossaryPageState();
}

class _GlossaryPageState extends State<GlossaryPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<GlossaryCubit>().load();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _isId =>
      context.read<SettingsCubit>().state is SettingsLoaded
          ? (context.read<SettingsCubit>().state as SettingsLoaded).language ==
              'id'
          : false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.of(context).glossaryTitle),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              controller: _searchController,
              hintText: Strings.of(context).glossarySearchHint,
              leading: const Icon(Icons.search),
              onChanged: (value) =>
                  context.read<GlossaryCubit>().search(value),
            ),
          ),
          Expanded(
            child: BlocBuilder<GlossaryCubit, GlossaryState>(
              builder: (context, state) {
                if (state is GlossaryLoading ||
                    state is GlossaryInitial) {
                  return const Center(child: CircularProgressIndicator.adaptive());
                }

                if (state is GlossaryFailure) {
                  return Center(child: Text(state.message));
                }

                if (state is GlossaryLoaded) {
                  if (state.isSearching) {
                    return _buildSearchResults(state.searchResults!);
                  }
                  return _buildCategories(state.categories);
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults(List<GlossaryTermEntity> results) {
    if (results.isEmpty) {
      return Center(child: Text(Strings.of(context).glossaryNoResults));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final term = results[index];
        return ListTile(
          title: Text(_isId ? term.termId : term.termEn),
          subtitle: Text(
            _isId ? term.definitionId : term.definitionEn,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => _navigateToDetail(term),
        );
      },
    );
  }

  Widget _buildCategories(List<GlossaryCategoryEntity> categories) {
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return ExpansionTile(
          title: Text(_isId ? category.nameId : category.nameEn),
          children: category.terms.map((term) {
            return ListTile(
              title: Text(_isId ? term.termId : term.termEn),
              subtitle: Text(
                _isId ? term.definitionId : term.definitionEn,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => _navigateToDetail(term),
            );
          }).toList(),
        );
      },
    );
  }

  void _navigateToDetail(GlossaryTermEntity term) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GlossaryDetailPage(term: term),
      ),
    );
  }
}
