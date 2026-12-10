// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_kv.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(KV)
final kVProvider = KVProvider._();

final class KVProvider extends $NotifierProvider<KV, StateKV> {
  KVProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kVProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kVHash();

  @$internal
  @override
  KV create() => KV();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateKV value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateKV>(value),
    );
  }
}

String _$kVHash() => r'4e24ee82136261ff2b4510218df8c900b82a426f';

abstract class _$KV extends $Notifier<StateKV> {
  StateKV build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateKV, StateKV>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateKV, StateKV>,
              StateKV,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
