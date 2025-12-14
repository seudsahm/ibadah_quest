import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/data/models/quest_entity.dart';
import 'package:isar/isar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'quest_provider.g.dart';

@riverpod
Stream<List<QuestEntity>> questsStream(QuestsStreamRef ref) async* {
  final db = await ref.watch(localDbProvider.future);

  // Return all quests for now.
  // TODO: Filter by Season/Daily logic later
  yield* db.questEntitys.where().watch(fireImmediately: true);
}
