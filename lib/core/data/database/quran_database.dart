import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/foundation.dart';

part 'quran_database.g.dart';

// -----------------------------------------------------------------------------
// TABLES
// -----------------------------------------------------------------------------

/// The 114 Surahs of the Quran.
/// Not explicitly in SQL dump, but essential for navigation.
class Surahs extends Table {
  IntColumn get id => integer().autoIncrement()(); // 1-indexed
  TextColumn get nameAr => text().named('name_ar')(); // e.g., الفاتحة
  TextColumn get nameEn => text().named('name_en')(); // e.g., Al-Fatiha
  TextColumn get englishTranslation =>
      text().named('english_translation').nullable()(); // e.g., The Opening
  IntColumn get number => integer()(); // Surah Number (1-114)
  IntColumn get ayahCount => integer().named('ayah_count')();
  TextColumn get revelationType =>
      text().named('revelation_type')(); // Meccan / Medinan
  IntColumn get pageStart => integer().named('page_start').nullable()();
}

class Ayahs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get number => integer()(); // Global Ayah Number
  TextColumn get textContent => text().named('text')(); // Uthmani text
  IntColumn get numberInSurah => integer()(); // number_in_surah
  IntColumn get page => integer()();
  IntColumn get surahId => integer().references(Surahs, #id)(); // surah_id
  IntColumn get hizbId => integer()(); // hizb_id
  IntColumn get juzId => integer()(); // juz_id
  BoolColumn get sajda => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
}

class Editions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get identifier => text()();
  TextColumn get language => text()();
  TextColumn get name => text()();
  TextColumn get englishName =>
      text().named('english_name')(); // snake_case in actual DB
  TextColumn get format => text()();
  TextColumn get type => text()();
  TextColumn get createdAt => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
}

/// Content of an Ayah for a specific edition.
/// Matches `ayah_edition` table in SQL dump.
@DataClassName('AyahEdition')
class AyahEditions extends Table {
  @override
  String get tableName => 'ayah_edition';

  IntColumn get id => integer().autoIncrement()();
  IntColumn get ayahId => integer().references(Ayahs, #id)();
  IntColumn get editionId => integer().references(Editions, #id)();
  TextColumn get data => text()(); // The translation text or audio url
  BoolColumn get isAudio => boolean().withDefault(const Constant(false))();
  TextColumn get createdAt => text().nullable()();
  TextColumn get updatedAt => text().nullable()();
}

// -----------------------------------------------------------------------------
// DATABASE CLASS
// -----------------------------------------------------------------------------

@DriftDatabase(tables: [Surahs, Ayahs, Editions, AyahEditions])
class QuranDatabase extends _$QuranDatabase {
  QuranDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'quran.db'));

    // Check if DB exists
    // Optimization: The InitializationScreen guarantees this file exists.
    // We no longer copy from assets to save bundle size.
    if (!await file.exists()) {
      debugPrint(
          'CRITICAL: quran.db NOT FOUND at ${file.path}. Navigation may fail.');
    }

    return NativeDatabase(file);
  });
}
