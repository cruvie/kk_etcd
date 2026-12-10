// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_backup.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Backup)
final backupProvider = BackupProvider._();

final class BackupProvider extends $NotifierProvider<Backup, StateBackup> {
  BackupProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'backupProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$backupHash();

  @$internal
  @override
  Backup create() => Backup();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateBackup value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateBackup>(value),
    );
  }
}

String _$backupHash() => r'd5a1075d2c00932299719545db915916476858b7';

abstract class _$Backup extends $Notifier<StateBackup> {
  StateBackup build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateBackup, StateBackup>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateBackup, StateBackup>,
              StateBackup,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
