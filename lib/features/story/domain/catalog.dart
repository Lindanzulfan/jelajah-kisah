// Model katalog dari index.json. Dart murni.

/// Jenjang cerita: A (TK, awal kelas 1), B (kelas 1–3), C (kelas 4–6).
enum StoryLevel {
  a('A'),
  b('B'),
  c('C');

  const StoryLevel(this.code);
  final String code;

  static StoryLevel? fromCode(String code) {
    for (final level in values) {
      if (level.code == code) return level;
    }
    return null;
  }
}

class Province {
  const Province({
    required this.id,
    required this.name,
    required this.mapX,
    required this.mapY,
  });

  final String id;
  final String name;

  /// Posisi pin di gambar peta, pecahan 0–1.
  final double mapX;
  final double mapY;
}

class CatalogStory {
  const CatalogStory({
    required this.id,
    required this.path,
    required this.title,
    required this.provinceId,
    required this.level,
    required this.durationMin,
    required this.cover,
  });

  final String id;

  /// Folder cerita, relatif terhadap folder `assets/`, misalnya `stories/timun-mas`.
  final String path;
  final String title;
  final String provinceId;
  final StoryLevel level;
  final int durationMin;

  /// Relatif terhadap [path].
  final String cover;
}

class Catalog {
  const Catalog({
    required this.schemaVersion,
    required this.provinces,
    required this.stories,
  });

  final int schemaVersion;
  final List<Province> provinces;
  final List<CatalogStory> stories;
}
