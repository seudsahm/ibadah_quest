import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'seerah_service.g.dart';

class SeerahChapter {
  final int id;
  final String title;
  final String content;

  SeerahChapter({
    required this.id,
    required this.title,
    required this.content,
  });
}

@Riverpod(keepAlive: true)
class SeerahService extends _$SeerahService {
  @override
  FutureOr<List<SeerahChapter>> build() async {
    return _loadSeerah();
  }

  Future<List<SeerahChapter>> _loadSeerah() async {
    try {
      final directory = await getApplicationDocumentsDirectory();

      // Recursive search for the file
      File? foundFile;
      try {
        final entities = directory.listSync(recursive: true);
        for (var entity in entities) {
          if (entity is File) {
            final name =
                entity.path.split(Platform.pathSeparator).last.toLowerCase();
            if (name == 'seeraah.json' || name == 'seerah.json') {
              foundFile = entity;
              debugPrint('SeerahService: Found content file at ${entity.path}');
              break;
            }
          }
        }
      } catch (e) {
        debugPrint('SeerahService: Error during recursive search: $e');
      }

      String jsonString;
      if (foundFile != null && await foundFile.exists()) {
        jsonString = await foundFile.readAsString();
        debugPrint(
            'SeerahService: Successfully read ${foundFile.path}, length: ${jsonString.length}');
      } else {
        debugPrint(
            'SeerahService: Could not find seeraah.json or seerah.json anywhere in ${directory.path}');
        return [];
      }

      if (jsonString.isEmpty) return [];

      final dynamic decoded = json.decode(jsonString);
      // Expected structure:
      // { "The Life of the Prophet...": { "table_of_contents": { "1": { "Title": "Content" }, ... } } }

      if (decoded is Map<String, dynamic>) {
        // Find the main object - keys might vary slightly, so grabbing the first value or looking for "table_of_contents"
        Map<String, dynamic>? tableOfContents;

        // Strategy 1: Look for "table_of_contents" recursively/deeply
        // Optimized: Just look at the first key's value
        if (decoded.isNotEmpty) {
          final firstKey = decoded.keys.first;
          final firstVal = decoded[firstKey];
          if (firstVal is Map<String, dynamic> &&
              firstVal.containsKey('table_of_contents')) {
            tableOfContents = firstVal['table_of_contents'];
          }
        }

        if (tableOfContents == null) {
          debugPrint('SeerahService: Could not find table_of_contents');
          return [];
        }

        final List<SeerahChapter> chapters = [];

        tableOfContents.forEach((key, value) {
          try {
            final int id = int.tryParse(key) ?? 0;
            if (value is Map<String, dynamic> && value.isNotEmpty) {
              final String title = value.keys.first;
              final dynamic contentVal = value[title];
              final String content = contentVal?.toString() ?? "";

              if (id > 0) {
                chapters
                    .add(SeerahChapter(id: id, title: title, content: content));
              }
            }
          } catch (e) {
            debugPrint('SeerahService: Error parsing chapter $key: $e');
          }
        });

        // Sort by ID
        chapters.sort((a, b) => a.id.compareTo(b.id));
        return chapters;
      } else {
        debugPrint('SeerahService: JSON root is not a Map');
        return [];
      }
    } catch (e, st) {
      debugPrint('SeerahService: Error loading seerah: $e\n$st');
      return [];
    }
  }
}
