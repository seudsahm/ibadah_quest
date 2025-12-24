import 'package:isar/isar.dart';

part 'dua_entity.g.dart';

@collection
class DuaEntity {
  Id id = Isar.autoIncrement;

  late String title;

  late String arabic;

  late String translation;

  String? transliteration;

  String category = 'General';

  String? reference;

  /// For contextual suggestions (e.g., 'morning', 'after_prayer', 'distress')
  List<String> tags = [];
}
