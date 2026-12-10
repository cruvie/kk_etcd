// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_global.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Global)
final globalProvider = GlobalProvider._();

final class GlobalProvider extends $NotifierProvider<Global, StateGlobal> {
  GlobalProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'globalProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$globalHash();

  @$internal
  @override
  Global create() => Global();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateGlobal value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateGlobal>(value),
    );
  }
}

String _$globalHash() => r'8fc68d47e94a0ad1f94bbd525aa3db0d6e32d642';

abstract class _$Global extends $Notifier<StateGlobal> {
  StateGlobal build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateGlobal, StateGlobal>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateGlobal, StateGlobal>,
              StateGlobal,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
