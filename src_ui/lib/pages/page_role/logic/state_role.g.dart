// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_role.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Role)
final roleProvider = RoleProvider._();

final class RoleProvider extends $NotifierProvider<Role, StateRole> {
  RoleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roleHash();

  @$internal
  @override
  Role create() => Role();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateRole value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateRole>(value),
    );
  }
}

String _$roleHash() => r'788177f1f11923614673f6c3dc779fa65c26200d';

abstract class _$Role extends $Notifier<StateRole> {
  StateRole build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateRole, StateRole>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateRole, StateRole>,
              StateRole,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
