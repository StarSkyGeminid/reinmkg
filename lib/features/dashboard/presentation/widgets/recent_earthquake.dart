import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reinmkg/features/earthquake/presentation/cubit/cubit.dart';
import 'package:reinmkg/core/localization/l10n/generated/strings.dart';

import 'earthquake_card.dart';

class RecentEarthquake extends StatelessWidget {
  const RecentEarthquake({super.key});

  @override
  Widget build(BuildContext context) {
    return EarthquakeCard(
      title: Strings.of(context).earthquakeRealtime,
      earthquakeStream: context.read<EarthquakeCubit>().recentEarthquakeStream,
    );
  }
}
