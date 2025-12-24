/// Represents the current sync status of the application.
enum SyncStatus {
  /// No sync operation in progress.
  idle,

  /// A sync operation is currently in progress.
  syncing,

  /// The last sync operation completed successfully.
  success,

  /// The last sync operation failed.
  error
}
