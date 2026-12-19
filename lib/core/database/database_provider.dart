import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Satu instance database untuk seluruh aplikasi. Hanya repository yang
/// membaca provider ini, bukan widget.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
