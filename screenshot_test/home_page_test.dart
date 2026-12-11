import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shelfsdk/audiobookshelf_api.dart' as shelfsdk;
import 'package:vaani/api/api_provider.dart';
import 'package:vaani/app/cover_image.dart';
import 'package:vaani/data/repositories/library_repository.dart'
    show NoLibrariesException;
import 'package:vaani/features/home/providers/home_shelves_provider.dart';
import 'package:vaani/features/player/core/audiobook_player.dart' as core;
import 'package:vaani/features/player/providers/audiobook_player.dart';
import 'package:vaani/pages/home_page.dart';
import 'package:vaani/settings/app_settings_provider.dart';
import 'package:vaani/settings/models/app_settings.dart' as model;
import 'package:vaani_domain/vaani_domain.dart';

import 'support/screenshot.dart';

class _Shelves extends HomeShelves {
  _Shelves(this._shelves);
  // A fresh stream per build: a rebuild (Try again) listens again.
  final Stream<List<Shelf>> Function() _shelves;
  @override
  Stream<List<Shelf>> build() => _shelves();
}

class _Covers extends CoverImage {
  _Covers(this._covers);
  final Map<String, Uint8List> _covers;
  @override
  Stream<Uint8List> build(ItemId id) =>
      Stream.value(_covers[id.value] ?? Uint8List(0));
}

class _Settings extends AppSettings {
  @override
  model.AppSettings build() => const model.AppSettings();
}

class _Player extends AudiobookPlayer {
  @override
  core.AudiobookPlayer build() => core.AudiobookPlayer(
    notificationSettings: () => const model.NotificationSettings(),
  );
}

const _lib = LibraryId('lib');

BookSummary _book(String id, String title, String author) => BookSummary(
  id: ItemId(id),
  libraryId: _lib,
  title: title,
  authors: [AuthorRef(name: author)],
);

final _shelves = [
  Shelf.items(
    id: 'continue-listening',
    label: 'Continue Listening',
    entries: [_book('b1', 'The Left Hand of Darkness', 'Ursula K. Le Guin')],
  ),
  Shelf.items(
    id: 'recently-added',
    label: 'Recently Added',
    entries: [
      _book('b2', 'Dune', 'Frank Herbert'),
      _book('b3', 'Piranesi', 'Susanna Clarke'),
      _book('b4', 'Kindred', 'Octavia E. Butler'),
    ],
  ),
  const Shelf.authors(
    id: 'newest-authors',
    label: 'Newest Authors',
    entries: [
      Author(id: AuthorId('a1'), libraryId: _lib, name: 'Frank Herbert'),
      Author(id: AuthorId('a2'), libraryId: _lib, name: 'Susanna Clarke'),
    ],
  ),
];

void main() {
  Future<void> home(
    WidgetTester tester,
    String name,
    Stream<List<Shelf>> Function() shelves,
  ) async {
    final covers = {
      'b1': await fakeCover(tester, Colors.indigo, label: 'Left Hand'),
      'b2': await fakeCover(tester, Colors.orange, label: 'Dune'),
      'b3': await fakeCover(tester, Colors.teal, label: 'Piranesi'),
      'b4': await fakeCover(tester, Colors.brown, label: 'Kindred'),
    };
    await screenshot(
      tester,
      name,
      const HomePage(),
      overrides: [
        homeShelvesProvider.overrideWith(() => _Shelves(shelves)),
        coverImageProvider.overrideWith2((_) => _Covers(covers)),
        appSettingsProvider.overrideWith(_Settings.new),
        audiobookPlayerProvider.overrideWith(_Player.new),
        meProvider.overrideWith(
          (ref) => shelfsdk.User.withSessionAndMostRecentProgress(
            id: 'u1',
            username: 'ann',
            type: shelfsdk.UserType.user,
            createdAt: DateTime(2024),
          ),
        ),
      ],
    );
  }

  testWidgets('home shelves', (tester) async {
    await home(tester, 'home-shelves', () => Stream.value(_shelves));
  });

  testWidgets('home empty', (tester) async {
    await home(tester, 'home-empty', () => Stream.value(const []));
  });

  testWidgets('home offline, nothing cached', (tester) async {
    await home(
      tester,
      'home-error-offline',
      () => Stream.error(const NetworkException('offline')),
    );
  });

  testWidgets('home signed out', (tester) async {
    await home(
      tester,
      'home-error-signed-out',
      () => Stream.error(const UnauthorizedException()),
    );
  });

  testWidgets('home, server has no libraries', (tester) async {
    await home(
      tester,
      'home-no-libraries',
      () => Stream.error(const NoLibrariesException()),
    );
  });

  testWidgets('home unknown error', (tester) async {
    await home(
      tester,
      'home-error-other',
      () => Stream.error(StateError('boom')),
    );
  });
}
