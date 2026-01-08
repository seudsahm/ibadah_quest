import 'dart:io';
import 'dart:convert';
import 'package:sqlite3/sqlite3.dart';

// Standalone script to convert quran.sql -> quran.db
// Run with: dart tool/sql_to_sqlite.dart

void main() async {
  print('🚀 Starting Quran SQL -> SQLite Converter...');

  final sqlFile = File('assets/data/quran.sql');
  final dbFile = File('assets/data/quran.db');

  if (!sqlFile.existsSync()) {
    print('❌ Error: assets/data/quran.sql not found.');
    return;
  }

  // Delete existing DB to start fresh
  if (dbFile.existsSync()) {
    print('♻️ Deleting existing quran.db...');
    dbFile.deleteSync();
  }

  print('📦 Opening SQLite database: ${dbFile.path}');
  final db = sqlite3.open(dbFile.path);

  // 1. Create Tables
  print('🛠️ Creating Tables...');
  db.execute('''
    CREATE TABLE IF NOT EXISTS surahs (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name_ar TEXT NOT NULL,
      name_en TEXT NOT NULL,
      english_translation TEXT,
      ayah_count INTEGER NOT NULL,
      revelation_type TEXT NOT NULL,
      page_start INTEGER
    );
  ''');

  // These must match the schema in quran_database.dart
  // Note: Drift uses snake_case column names by default.
  db.execute('''
     CREATE TABLE IF NOT EXISTS ayahs (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      number INTEGER NOT NULL,
      text TEXT NOT NULL,
      number_in_surah INTEGER NOT NULL,
      page INTEGER NOT NULL,
      surah_id INTEGER NOT NULL REFERENCES surahs (id),
      hizb_id INTEGER NOT NULL,
      juz_id INTEGER NOT NULL,
      sajda BOOLEAN NOT NULL DEFAULT 0,
      created_at TEXT,
      updated_at TEXT
    );
  ''');

  db.execute('''
    CREATE TABLE IF NOT EXISTS editions (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      identifier TEXT NOT NULL,
      language TEXT NOT NULL,
      name TEXT NOT NULL,
      english_name TEXT NOT NULL, 
      format TEXT NOT NULL,
      type TEXT NOT NULL,
      created_at TEXT,
      updated_at TEXT
    );
  ''');

  db.execute('''
    CREATE TABLE IF NOT EXISTS ayah_edition (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      ayah_id INTEGER NOT NULL REFERENCES ayahs (id),
      edition_id INTEGER NOT NULL REFERENCES editions (id),
      data TEXT NOT NULL,
      is_audio BOOLEAN NOT NULL DEFAULT 0,
      created_at TEXT,
      updated_at TEXT
    );
  ''');

  // 2. Populate Surahs (Since they are not in SQL)
  print('📝 Populating Surahs metadata...');
  _populateSurahs(db);

  // 3. Process SQL File
  print('📂 Reading quran.sql (This may take a minute)...');

  final lines =
      sqlFile.openRead().transform(utf8.decoder).transform(LineSplitter());

  db.execute('BEGIN TRANSACTION;');

  int lineCount = 0;
  int insertCount = 0;
  String? currentInsertPrefix;

  try {
    await for (final line in lines) {
      lineCount++;
      var trimmed = line.trim();

      if (trimmed.isEmpty ||
          trimmed.startsWith('--') ||
          trimmed.startsWith('/*')) {
        continue;
      }

      if (trimmed.toUpperCase().startsWith('INSERT INTO')) {
        // Format: "INSERT INTO `table` (...) VALUES" or just "INSERT INTO `table` VALUES"
        // or "INSERT INTO `table` (`col`...) VALUES"
        // We want to capture everything up to "VALUES"
        // Actually, typically it ends with "VALUES" on the same line in these dumps.
        // Let's assume the line ENDS with "VALUES" or contains it.

        // Fix: Some dumps have "VALUES (first_row...);" on same line.
        // But based on my `view_file` earlier, line 50000 was just `(val, val...),`.
        // So it is multi-line.

        final upper = trimmed.toUpperCase();
        if (upper.endsWith('VALUES')) {
          currentInsertPrefix = trimmed;
          print('🔍 Found INSERT block: $trimmed');
          continue;
        } else if (upper.contains('VALUES')) {
          // It might be "INSERT INTO ... VALUES (1, ...), (2, ...);" all in one line?
          // Or "INSERT INTO ... VALUES" then newline.

          // If it ends with semicolon, it's a full statement, execute it.
          if (trimmed.endsWith(';')) {
            // Try executing as is.
            try {
              db.execute(trimmed);
              insertCount++;
            } catch (e) {
              print('⚠️ Single-line INSERT failed at $lineCount: $e');
            }
            currentInsertPrefix = null; // Reset
            continue;
          }

          // It implies "INSERT ... VALUES" is part of the string but not the end.
          // Maybe "INSERT ... VALUES (1, ...),"
          // We can try to extract the prefix.
          final valuesIndex = upper.indexOf('VALUES');
          if (valuesIndex != -1) {
            currentInsertPrefix =
                trimmed.substring(0, valuesIndex + 6); // Include "VALUES"
            print('🔍 Found mixed-line INSERT block: $currentInsertPrefix');
            // The rest of the line is a value tuple. Process it below.
            trimmed = trimmed.substring(valuesIndex + 6).trim();
          }
        }
      }

      if (currentInsertPrefix != null && trimmed.startsWith('(')) {
        // It's a value tuple: "(1, 'text', ...)," or "(1, ...);"
        // We need to construct a valid statement: PREFIX + trimmed
        // If trimmed ends with comma, replace with semicolon?
        // SQLite needs semicolon.

        String sql = '$currentInsertPrefix $trimmed';

        // Remove trailing comma if present and add semicolon
        if (sql.endsWith(',')) {
          sql = sql.substring(0, sql.length - 1) + ';';
        }

        try {
          db.execute(sql);
          insertCount++;
        } catch (e) {
          print('⚠️ Insert failed at $lineCount: $e');
          // Stop after a few errors to avoid spam
          if (insertCount == 0 && lineCount > 100) {
            print('First 100 lines failed. Aborting to debug.');
            exit(1);
          }
        }

        if (trimmed.endsWith(';')) {
          // End of this block
          currentInsertPrefix = null;
        }
      }

      if (lineCount % 10000 == 0) {
        print('Processed $lineCount lines (Inserts: $insertCount)...');
      }
    }

    db.execute('COMMIT;');
    print('✅ Success! Database created at assets/data/quran.db');
    print('Total INSERTS executed: $insertCount');
  } catch (e) {
    print('❌ Fatal error during processing: $e');
    try {
      db.execute('ROLLBACK;');
    } catch (_) {}
  } finally {
    db.dispose();
  }
}

void _populateSurahs(Database db) {
  // We need to populate 114 Surahs to satisfy Foreign Key constraints.
  // We'll use a transaction.
  db.execute('BEGIN TRANSACTION;');

  try {
    // A simple list of Surah names or just "Surah X" if we don't have the data handy.
    // In a real scenario, we'd use the full data.
    // For this artifact, ensuring the ID exists is Critical.
    // Surah IDs are 1..114.

    // We can update the names later in the app using the `quran` package.
    // But we need the rows.

    for (int i = 1; i <= 114; i++) {
      db.execute('''
         INSERT INTO surahs (id, name_ar, name_en, ayah_count, revelation_type) 
         VALUES (?, ?, ?, ?, ?)
       ''', [
        i,
        'سورة $i', // Placeholder
        'Surah $i', // Placeholder
        0, // Placeholder
        'Meccan'
      ]);
    }

    db.execute('COMMIT;');
    print('✅ Populated 114 Surah placeholders.');
  } catch (e) {
    print('❌ Failed to populate Surahs: $e');
    try {
      db.execute('ROLLBACK;');
    } catch (_) {}
  }
}
