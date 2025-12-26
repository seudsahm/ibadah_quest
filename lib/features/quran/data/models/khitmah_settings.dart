import 'package:isar/isar.dart';

part 'khitmah_settings.g.dart';

@collection
class KhitmahSettings {
  Id id = Isar.autoIncrement;

  late int userId;

  int targetCompletions = 1; // Default 1 khitmah

  int currentPagesRead = 0; // Cumulative pages read

  DateTime? startDate; // When the khitmah plan started (e.g., Ramadan 1st)

  // Helper logic
  int get totalPages => 604 * targetCompletions;

  // Basic calculation helpers can live here or in controller
}
