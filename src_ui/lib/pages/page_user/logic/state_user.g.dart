// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_user.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(User)
final userProvider = UserProvider._();

final class UserProvider extends $NotifierProvider<User, StateUser> {
  UserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userHash();

  @$internal
  @override
  User create() => User();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateUser value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateUser>(value),
    );
  }
}

String _$userHash() => r'975a9e17bc963700a8c78f1a75e207b083f58892';

abstract class _$User extends $Notifier<StateUser> {
  StateUser build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateUser, StateUser>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateUser, StateUser>,
              StateUser,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
