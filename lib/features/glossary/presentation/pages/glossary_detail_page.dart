import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reinmkg/features/general/settings/presentation/cubit/settings_cubit.dart';

import '../../domain/entities/entities.dart';

class GlossaryDetailPage extends StatelessWidget {
  final GlossaryTermEntity term;

  const GlossaryDetailPage({super.key, required this.term});

  @override
  Widget build(BuildContext context) {
    final isId = context.read<SettingsCubit>().state is SettingsLoaded
        ? (context.read<SettingsCubit>().state as SettingsLoaded).language ==
            'id'
        : false;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isId ? term.termId : term.termEn,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (isId && term.termEn != term.termId) ...[
              const SizedBox(height: 4),
              Text(
                term.termEn,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
            const SizedBox(height: 24),
            Text(
              isId ? term.definitionId : term.definitionEn,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    height: 1.6,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
