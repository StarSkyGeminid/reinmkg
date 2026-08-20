import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reinmkg/features/earthquake/presentation/cubit/cubit.dart';
import 'package:reinmkg/core/localization/l10n/generated/strings.dart';

import 'earthquake_card.dart';

class LastEarthquakeFelt extends StatelessWidget {
  const LastEarthquakeFelt({super.key});

  @override
  Widget build(BuildContext context) {
    return EarthquakeCard(
      title: Strings.of(context).earthquakeFelt,
      earthquakeStream: context.read<EarthquakeCubit>().lastEarthquakeStream,
    );
  }
}
