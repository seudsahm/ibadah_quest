import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/core/data/database/quran_database.dart';
import 'package:flutter/foundation.dart';

final quranDatabaseProvider = Provider<QuranDatabase>((ref) {
  return QuranDatabase();
});

final quranRepositoryProvider = Provider<QuranRepository>((ref) {
  final db = ref.watch(quranDatabaseProvider);
  return QuranRepository(db);
});

class QuranRepository {
  final QuranDatabase _db;

  QuranRepository(this._db);

  /// Get all Ayahs for a specific Surah
  Future<List<Ayah>> getAyahs(int surahId) async {
    return (_db.select(_db.ayahs)
          ..where((tbl) => tbl.surahId.equals(surahId))
          ..orderBy([(t) => OrderingTerm(expression: t.numberInSurah)]))
        .get();
  }

  /// Get all Ayahs for a whole Juz
  Future<List<Ayah>> getAyahsByJuz(int juzId) async {
    return (_db.select(_db.ayahs)
          ..where((tbl) => tbl.juzId.equals(juzId))
          ..orderBy([(t) => OrderingTerm(expression: t.number)]))
        .get();
  }

  /// Get specific Ayah
  Future<Ayah?> getAyah(int surahId, int numberInSurah) async {
    return (_db.select(_db.ayahs)
          ..where((tbl) =>
              tbl.surahId.equals(surahId) &
              tbl.numberInSurah.equals(numberInSurah)))
        .getSingleOrNull();
  }

  /// Get translation/tafsir for a specific Surah and Edition
  Future<List<AyahEdition>> getAyahEditions(
      int surahId, String editionIdentifier) async {
    // Join AyahEditions with Ayahs to filter by SurahId
    // Alternatively, fetch IDs first.
    // Optimized: Join.

    try {
      final query = _db.select(_db.ayahEditions).join([
        innerJoin(_db.ayahs, _db.ayahs.id.equalsExp(_db.ayahEditions.ayahId)),
        innerJoin(
            _db.editions, _db.editions.id.equalsExp(_db.ayahEditions.editionId))
      ]);

      query.where(_db.ayahs.surahId.equals(surahId) &
          _db.editions.identifier.equals(editionIdentifier));
      query.orderBy([OrderingTerm(expression: _db.ayahs.numberInSurah)]);

      final rows = await query.get();
      return rows.map((row) => row.readTable(_db.ayahEditions)).toList();
    } catch (e) {
      // Fallback: If table missing or query fails, return empty list
      // This prevents crash if the DB asset is just the bare quran text.
      print("Error fetching editions: $e");
      return [];
    }
  }

  /// Get available Editions (Translations/Tafsirs)
  Future<List<Edition>> getAvailableEditions({String? type}) async {
    try {
      if (type != null) {
        return (_db.select(_db.editions)..where((tbl) => tbl.type.equals(type)))
            .get();
      }
      return _db.select(_db.editions).get();
    } catch (e) {
      return [];
    }
  }

  /// DEBUG: Check if data exists
  Future<void> debugDataCheck() async {
    try {
      final editionsCount = await _db
          .customSelect('SELECT COUNT(*) as c FROM editions')
          .getSingle();
      final ayahsCount =
          await _db.customSelect('SELECT COUNT(*) as c FROM ayahs').getSingle();
      final ayahEditionsCount = await _db
          .customSelect('SELECT COUNT(*) as c FROM ayah_edition')
          .getSingle();

      debugPrint("DB DEBUG: Editions Count: ${editionsCount.data['c']}");
      debugPrint("DB DEBUG: Ayahs Count: ${ayahsCount.data['c']}");
      debugPrint(
          "DB DEBUG: AyahEditions Count: ${ayahEditionsCount.data['c']}");

      if (editionsCount.data['c'] == 0) {
        debugPrint(
            "DB DEBUG: CRITICAL - Editions table is empty! BEGINNING REPAIR...");
        await repairMissingEditions();
      }
    } catch (e) {
      debugPrint("DB DEBUG: Error checking data: $e");
    }
  }

  /// RESTORE MISSING METADATA from mainsql.txt
  /// This bridges the gap between the empty editions table and the populated ayah_edition table.
  /// We explicitly use the IDs from the SQL dump to ensure Foreign Key integrity.
  Future<void> repairMissingEditions() async {
    try {
      debugPrint("DB REPAIR: Restoring ALL edition metadata (134 items)...");

      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (1, 'ar.muyassar', 'ar', 'تفسير المیسر', 'King Fahad Quran Complex', 'text', 'tafsir')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (2, 'az.mammadaliyev', 'az', 'Məmmədəliyev & Bünyadov', 'Vasim Mammadaliyev and Ziya Bunyadov', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (3, 'az.musayev', 'az', 'Musayev', 'Alikhan Musayev', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (4, 'bn.bengali', 'bn', 'মুহিউদ্দীন খান', 'Muhiuddin Khan', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (5, 'cs.hrbek', 'cs', 'Hrbek', 'Preklad I. Hrbek', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (6, 'cs.nykl', 'cs', 'Nykl', 'A. R. Nykl', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (7, 'de.aburida', 'de', 'Abu Rida', 'Abu Rida Muhammad ibn Ahmad ibn Rassoul', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (8, 'de.bubenheim', 'de', 'Bubenheim & Elyas', 'A. S. F. Bubenheim and N. Elyas', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (9, 'de.khoury', 'de', 'Khoury', 'Adel Theodor Khoury', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (10, 'de.zaidan', 'de', 'Zaidan', 'Amir Zaidan', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (11, 'dv.divehi', 'dv', 'ދިވެހި', 'Office of the President of Maldives', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (12, 'en.ahmedali', 'en', 'Ahmed Ali', 'Ahmed Ali', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (13, 'en.ahmedraza', 'en', 'Ahmed Raza Khan', 'Ahmed Raza Khan', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (14, 'en.arberry', 'en', 'Arberry', 'A. J. Arberry', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (15, 'en.asad', 'en', 'Asad', 'Muhammad Asad', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (16, 'en.daryabadi', 'en', 'Daryabadi', 'Abdul Majid Daryabadi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (17, 'en.hilali', 'en', 'Hilali & Khan', 'Muhammad Taqi-ud-Din al-Hilali and Muhammad Muhsin Khan', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (18, 'en.pickthall', 'en', 'Pickthall', 'Mohammed Marmaduke William Pickthall', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (19, 'en.qaribullah', 'en', 'Qaribullah & Darwish', 'Hasan al-Fatih Qaribullah and Ahmad Darwish', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (20, 'en.sahih', 'en', 'Saheeh International', 'Saheeh International', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (21, 'en.sarwar', 'en', 'Sarwar', 'Muhammad Sarwar', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (22, 'en.yusufali', 'en', 'Yusuf Ali', 'Abdullah Yusuf Ali', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (23, 'fa.ayati', 'fa', 'آیتی', 'AbdolMohammad Ayati', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (24, 'fa.fooladvand', 'fa', 'فولادوند', 'Mohammad Mahdi Fooladvand', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (25, 'fa.ghomshei', 'fa', 'الهی قمشه‌ای', 'Mahdi Elahi Ghomshei', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (26, 'fa.makarem', 'fa', 'مکارم شیرازی', 'Naser Makarem Shirazi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (27, 'fr.hamidullah', 'fr', 'Hamidullah', 'Muhammad Hamidullah', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (28, 'ha.gumi', 'ha', 'Gumi', 'Abubakar Mahmoud Gumi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (29, 'hi.hindi', 'hi', 'फ़ारूक़ ख़ान & नदवी', 'Suhel Farooq Khan and Saifur Rahman Nadwi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (30, 'id.indonesian', 'id', 'Bahasa Indonesia', 'Unknown', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (31, 'it.piccardo', 'it', 'Piccardo', 'Hamza Roberto Piccardo', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (32, 'ja.japanese', 'ja', 'Japanese', 'Unknown', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (33, 'ko.korean', 'ko', 'Korean', 'Unknown', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (34, 'ku.asan', 'ku', 'ته‌فسیری ئاسان', 'Burhan Muhammad-Amin', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (35, 'ml.abdulhameed', 'ml', 'അബ്ദുല്‍ ഹമീദ് & പറപ്പൂര്‍', 'Cheriyamundam Abdul Hameed and Kunhi Mohammed Parappoor', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (36, 'nl.keyzer', 'nl', 'Keyzer', 'Salomo Keyzer', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (37, 'no.berg', 'no', 'Einar Berg', 'Einar Berg', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (38, 'pl.bielawskiego', 'pl', 'Bielawskiego', 'Józefa Bielawskiego', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (39, 'pt.elhayek', 'pt', 'El-Hayek', 'Samir El-Hayek', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (40, 'ro.grigore', 'ro', 'Grigore', 'George Grigore', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (41, 'ru.kuliev', 'ru', 'Кулиев', 'Elmir Kuliev', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (42, 'ru.osmanov', 'ru', 'Османов', 'Magomed-Nuri Osmanovich Osmanov', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (43, 'ru.porokhova', 'ru', 'Порохова', 'V. Porokhova', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (44, 'sd.amroti', 'sd', 'امروٽي', 'Taj Mehmood Amroti', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (45, 'so.abduh', 'so', 'Abduh', 'Mahmud Muhammad Abduh', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (46, 'sq.ahmeti', 'sq', 'Sherif Ahmeti', 'Sherif Ahmeti', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (47, 'sq.mehdiu', 'sq', 'Feti Mehdiu', 'Feti Mehdiu', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (48, 'sq.nahi', 'sq', 'Efendi Nahi', 'Hasan Efendi Nahi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (49, 'sv.bernstrom', 'sv', 'Bernström', 'Knut Bernström', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (50, 'sw.barwani', 'sw', 'Al-Barwani', 'Ali Muhsin Al-Barwani', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (51, 'ta.tamil', 'ta', 'ஜான் டிரஸ்ட்', 'Jan Turst Foundation', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (52, 'tg.ayati', 'tg', 'Оятӣ', 'AbdolMohammad Ayati', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (53, 'th.thai', 'th', 'ภาษาไทย', 'King Fahad Quran Complex', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (54, 'tr.ates', 'tr', 'Süleyman Ateş', 'Suleyman Ates', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (55, 'tr.bulac', 'tr', 'Alİ Bulaç', 'Alİ Bulaç', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (56, 'tr.diyanet', 'tr', 'Diyanet İşleri', 'Diyanet Isleri', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (57, 'tr.golpinarli', 'tr', 'Abdulbakî Gölpınarlı', 'Abdulbaki Golpinarli', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (58, 'tr.ozturk', 'tr', 'Öztürk', 'Yasar Nuri Ozturk', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (59, 'tr.transliteration', 'tr', 'Çeviriyazı', 'Muhammet Abay', 'text', 'transliteration')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (60, 'tr.vakfi', 'tr', 'Diyanet Vakfı', 'Diyanet Vakfi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (61, 'tr.yazir', 'tr', 'Elmalılı Hamdi Yazır', 'Elmalili Hamdi Yazir', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (62, 'tr.yildirim', 'tr', 'Suat Yıldırım', 'Suat Yildirim', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (63, 'tr.yuksel', 'tr', 'Edip Yüksel', 'Edip Yüksel', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (64, 'tt.nugman', 'tt', 'Yakub Ibn Nugman', 'Yakub Ibn Nugman', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (65, 'ug.saleh', 'ug', 'محمد صالح', 'Muhammad Saleh', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (66, 'ur.ahmedali', 'ur', 'احمد علی', 'Ahmed Ali', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (67, 'ur.jalandhry', 'ur', 'جالندہری', 'Fateh Muhammad Jalandhry', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (68, 'ur.jawadi', 'ur', 'علامہ جوادی', 'Syed Zeeshan Haider Jawadi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (69, 'ur.kanzuliman', 'ur', 'احمد رضا خان', 'Ahmed Raza Khan', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (70, 'ur.qadri', 'ur', 'طاہر القادری', 'Tahir ul Qadri', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (71, 'uz.sodik', 'uz', 'Мухаммад Содик', 'Muhammad Sodik Muhammad Yusuf', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (72, 'en.maududi', 'en', 'Maududi', 'Abul Ala Maududi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (73, 'en.shakir', 'en', 'Shakir', 'Mohammad Habib Shakir', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (74, 'en.transliteration', 'en', 'Transliteration', 'English Transliteration', 'text', 'transliteration')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (75, 'es.cortes', 'es', 'Cortes', 'Julio Cortes', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (76, 'fa.ansarian', 'fa', 'انصاریان', 'Hussain Ansarian', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (77, 'quran-simple', 'ar', 'Simple', 'Simple', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (78, 'quran-simple-clean', 'ar', 'Simple Clean', 'Simple Clean', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (79, 'quran-simple-enhanced', 'ar', 'Simple Enhanced', 'Simple Enhanced', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (80, 'quran-simple-min', 'ar', 'Simple Minimal', 'Simple Minimal', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (81, 'quran-uthmani-min', 'ar', 'Uthmani Minimal', 'Uthmani Minimal', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (82, 'quran-uthmani', 'ar', 'Uthamani', 'Uthamani', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (83, 'bg.theophanov', 'bg', 'Теофанов', 'Tzvetan Theophanov', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (84, 'bs.mlivo', 'bs', 'Mlivo', 'Mustafa Mlivo', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (85, 'fa.bahrampour', 'fa', 'بهرام پور', 'Abolfazl Bahrampour', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (86, 'es.asad', 'es', 'Asad', 'Muhammad Asad - Abdurrasak Pérez', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (87, 'fa.khorramshahi', 'fa', 'خرمشاهی', 'Baha''oddin Khorramshahi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (88, 'fa.mojtabavi', 'fa', 'مجتبوی', 'Sayyed Jalaloddin Mojtabavi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (89, 'hi.farooq', 'hi', 'फ़ारूक़ ख़ान & अहमद', 'Muhammad Farooq Khan and Muhammad Ahmed', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (90, 'id.muntakhab', 'id', 'Quraish Shihab', 'Muhammad Quraish Shihab et al.', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (91, 'ms.basmeih', 'ms', 'Basmeih', 'Abdullah Muhammad Basmeih', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (92, 'ru.abuadel', 'ru', 'Абу Адель', 'Abu Adel', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (93, 'ru.krachkovsky', 'ru', 'Крачковский', 'Ignaty Yulianovich Krachkovsky', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (94, 'ru.muntahab', 'ru', 'Аль-Мунтахаб', 'Ministry of Awqaf, Egypt', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (95, 'ru.sablukov', 'ru', 'Саблуков', 'Gordy Semyonovich Sablukov', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (96, 'ur.junagarhi', 'ur', 'محمد جوناگڑھی', 'Muhammad Junagarhi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (97, 'ur.maududi', 'ur', 'ابوالاعلی مودودی', 'Abul A''ala Maududi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (98, 'zh.jian', 'zh', 'Ma Jian', 'Ma Jian', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (99, 'zh.majian', 'zh', 'Ma Jian (Traditional)', 'Ma Jian', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (100, 'fa.khorramdel', 'fa', 'خرمدل', 'Mostafa Khorramdel', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (101, 'fa.moezzi', 'fa', 'معزی', 'Mohammad Kazem Moezzi', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (102, 'bs.korkut', 'bs', 'Korkut', 'Besim Korkut', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (103, 'ar.jalalayn', 'ar', 'تفسير الجلالين', 'Jalal ad-Din al-Mahalli and Jalal ad-Din as-Suyuti', 'text', 'tafsir')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (104, 'quran-tajweed', 'ar', 'Tajweed', 'Tajweed', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (105, 'quran-wordbyword', 'ar', 'Word By Word', 'Word By Word', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (106, 'ar.abdulbasitmurattal', 'ar', 'Abdul Basit', 'Abdul Basit', 'audio', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (107, 'ar.abdullahbasfar', 'ar', 'Abdullah Basfar', 'Abdullah Basfar', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (108, 'ar.abdurrahmaansudais', 'ar', 'Abdurrahmaan As-Sudais', 'Abdurrahmaan As-Sudais', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (109, 'ar.abdulsamad', 'ar', 'Abdul Samad', 'Abdul Samad', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (110, 'ar.shaatree', 'ar', 'Abu Bakr Ash-Shaatree', 'Abu Bakr Ash-Shaatree', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (111, 'ar.ahmedajamy', 'ar', 'Ahmed ibn Ali al-Ajamy', 'Ahmed ibn Ali al-Ajamy', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (112, 'ar.alafasy', 'ar', 'Alafasy', 'Alafasy', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (113, 'ar.hanirifai', 'ar', 'Hani Rifai', 'Hani Rifai', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (114, 'ar.husary', 'ar', 'Husary', 'Husary', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (115, 'ar.husarymujawwad', 'ar', 'Husary (Mujawwad)', 'Husary (Mujawwad)', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (116, 'ar.hudhaify', 'ar', 'Hudhaify', 'Hudhaify', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (117, 'ar.ibrahimakhbar', 'ar', 'Ibrahim Akhdar', 'Ibrahim Akhdar', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (118, 'ar.mahermuaiqly', 'ar', 'Maher Al Muaiqly', 'Maher Al Muaiqly', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (119, 'ar.minshawi', 'ar', 'Minshawi', 'Minshawi', 'audio', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (120, 'ar.minshawimujawwad', 'ar', 'Minshawy (Mujawwad)', 'Minshawy (Mujawwad)', 'audio', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (121, 'ar.muhammadayyoub', 'ar', 'Muhammad Ayyoub', 'Muhammad Ayyoub', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (122, 'ar.muhammadjibreel', 'ar', 'Muhammad Jibreel', 'Muhammad Jibreel', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (123, 'ar.saoodshuraym', 'ar', 'Saood bin Ibraaheem Ash-Shuraym', 'Saood bin Ibraaheem Ash-Shuraym', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (124, 'en.walk', 'en', 'Ibrahim Walk', 'Ibrahim Walk', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (125, 'fa.hedayatfarfooladvand', 'fa', 'Fooladvand - Hedayatfar', 'Fooladvand - Hedayatfar', 'audio', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (126, 'ar.parhizgar', 'ar', 'Parhizgar', 'Parhizgar', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (127, 'ur.khan', 'ur', 'Shamshad Ali Khan', 'Shamshad Ali Khan', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (128, 'zh.chinese', 'zh', '中文', 'Chinese', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (129, 'fr.leclerc', 'fr', 'Youssouf Leclerc', 'Youssouf Leclerc', 'audio', 'versebyverse')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (130, 'quran-kids', 'ar', 'Kids', 'Kids', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (131, 'quran-corpus-qd', 'ar', 'Corpus', 'Corpus', 'text', 'quran')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (132, 'si.naseemismail', 'si', 'Naseem Ismail', 'Naseem Isamil and Masoor Maulana, Kaleel', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (133, 'quran-buck', 'ar', 'Buck', 'Buck', 'text', 'translation')");
      await _db.customStatement(
          "INSERT INTO editions (id, identifier, language, name, english_name, format, type) VALUES (134, 'zh.mazhonggang', 'zh', 'Ma Zhong Gang', '马仲刚', 'text', 'translation')");

      debugPrint(
          "DB REPAIR: Metadata restoration complete. Translations should now work.");
    } catch (e) {
      debugPrint("DB REPAIR FAIL: $e");
    }
  }
}
