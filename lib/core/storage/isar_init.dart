import 'package:isar/isar.dart';

/// Handles Isar instance setup; actual schema injection happens higher up.
class IsarInitializer {
  const IsarInitializer._();

  /// Ensures a shared Isar instance is available. Replace directory logic when wiring native platforms.
  static Future<Isar> ensureInstance({
    required List<CollectionSchema<dynamic>> schemas,
    String name = 'pocki',
  }) async {
    final existing = Isar.getInstance(name);
    if (existing != null) {
      return existing;
    }

    // TODO: Provide platform-specific directory (e.g., path_provider) when wiring actual persistence.
    return Isar.open(schemas, name: name, inspector: false);
  }
}
