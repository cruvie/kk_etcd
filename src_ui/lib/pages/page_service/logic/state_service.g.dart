// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'state_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Service)
final serviceProvider = ServiceProvider._();

final class ServiceProvider extends $NotifierProvider<Service, StateService> {
  ServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serviceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serviceHash();

  @$internal
  @override
  Service create() => Service();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(StateService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<StateService>(value),
    );
  }
}

String _$serviceHash() => r'a28320d112f0ae23cf3de072e9cb0a79480ff342';

abstract class _$Service extends $Notifier<StateService> {
  StateService build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<StateService, StateService>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<StateService, StateService>,
              StateService,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
