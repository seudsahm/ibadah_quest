class SyncService {
  // Simulating Release 1: Simple JSON merging
  // In real implementation, this would interact with the Database Repository
  Map<String, dynamic> localDb = {};

  void receiveP2PPayload(Map<String, dynamic> payload) {
    if (payload.isEmpty) return;

    final childId = payload['child_id'];
    // final tasks = payload['tasks'] as List; // Dynamic casting issue potential, cautious

    if (!localDb.containsKey(childId)) {
      localDb[childId] = {'tasks': []};
    }

    final incomingTasks = payload['tasks'];
    if (incomingTasks is List) {
      final currentTasks = localDb[childId]['tasks'] as List;

      // Simple Append for MVP Integration Test
      // Real app would check IDs to avoid duplicates
      currentTasks.addAll(incomingTasks);
    }
  }
}
