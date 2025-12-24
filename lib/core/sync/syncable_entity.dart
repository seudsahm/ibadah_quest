/// Mixin for entities that can be synchronized across devices.
/// Use this for any Isar entity that should be synced to the cloud.
mixin SyncableEntity {
  /// Unique identifier for the device that created this record.
  abstract String deviceGuid;

  /// Flag indicating if this record has been synced to the cloud.
  abstract bool isSynced;

  /// Timestamp from the server, used for conflict resolution (Last-Write-Wins).
  abstract DateTime? serverTimestamp;
}
