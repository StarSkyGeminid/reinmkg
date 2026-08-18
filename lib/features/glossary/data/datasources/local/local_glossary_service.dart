import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../models/models.dart';

abstract class LocalGlossaryService {
  Future<List<GlossaryCategoryModel>> getGlossary();
}

class LocalGlossaryServiceImpl implements LocalGlossaryService {
  List<GlossaryCategoryModel>? _cache;

  @override
  Future<List<GlossaryCategoryModel>> getGlossary() async {
    if (_cache != null) return _cache!;

    final jsonString = await rootBundle.loadString(
      'lib/assets/json/glossary.json',
    );

    _cache = await compute(parseGlossaryCategories, jsonString);
    return _cache!;
  }
}
