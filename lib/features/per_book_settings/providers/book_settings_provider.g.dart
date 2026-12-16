// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What the user chose for one book of the active account; nothing chosen
/// when signed out or nothing was saved. Kept alive: the play button reads
/// it with no widget listening, which would dispose it mid-load.

@ProviderFor(BookSettings)
final bookSettingsProvider = BookSettingsFamily._();

/// What the user chose for one book of the active account; nothing chosen
/// when signed out or nothing was saved. Kept alive: the play button reads
/// it with no widget listening, which would dispose it mid-load.
final class BookSettingsProvider
    extends $AsyncNotifierProvider<BookSettings, model.BookSettings> {
  /// What the user chose for one book of the active account; nothing chosen
  /// when signed out or nothing was saved. Kept alive: the play button reads
  /// it with no widget listening, which would dispose it mid-load.
  BookSettingsProvider._({
    required BookSettingsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'bookSettingsProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$bookSettingsHash();

  @override
  String toString() {
    return r'bookSettingsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  BookSettings create() => BookSettings();

  @override
  bool operator ==(Object other) {
    return other is BookSettingsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$bookSettingsHash() => r'29091387d6ecef3b40b23bffaa15db708deee3f4';

/// What the user chose for one book of the active account; nothing chosen
/// when signed out or nothing was saved. Kept alive: the play button reads
/// it with no widget listening, which would dispose it mid-load.

final class BookSettingsFamily extends $Family
    with
        $ClassFamilyOverride<
          BookSettings,
          AsyncValue<model.BookSettings>,
          model.BookSettings,
          FutureOr<model.BookSettings>,
          String
        > {
  BookSettingsFamily._()
    : super(
        retry: null,
        name: r'bookSettingsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// What the user chose for one book of the active account; nothing chosen
  /// when signed out or nothing was saved. Kept alive: the play button reads
  /// it with no widget listening, which would dispose it mid-load.

  BookSettingsProvider call(String bookId) =>
      BookSettingsProvider._(argument: bookId, from: this);

  @override
  String toString() => r'bookSettingsProvider';
}

/// What the user chose for one book of the active account; nothing chosen
/// when signed out or nothing was saved. Kept alive: the play button reads
/// it with no widget listening, which would dispose it mid-load.

abstract class _$BookSettings extends $AsyncNotifier<model.BookSettings> {
  late final _$args = ref.$arg as String;
  String get bookId => _$args;

  FutureOr<model.BookSettings> build(String bookId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<model.BookSettings>, model.BookSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<model.BookSettings>, model.BookSettings>,
              AsyncValue<model.BookSettings>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
