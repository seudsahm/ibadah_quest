import 'package:ibadah_quest/data/models/log_entity.dart';
import 'package:ibadah_quest/data/models/quest_entity.dart';
import 'package:ibadah_quest/data/models/user_entity.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_db.g.dart';

@Riverpod(keepAlive: true)
Future<Isar> localDb(LocalDbRef ref) async {
  final dir = await getApplicationDocumentsDirectory();
  if (Isar.instanceNames.isEmpty) {
    return Isar.open(
      [UserEntitySchema, QuestEntitySchema, LogEntitySchema],
      directory: dir.path,
      inspector: true,
    );
  }
  return Isar.getInstance()!;
}
