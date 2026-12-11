import 'dart:math';

import 'package:flutter_hooks/flutter_hooks.dart';

/// Light-hearted stand-ins for what the server does not know, or for an
/// empty list. One is picked at random each time a screen shows one.
///
/// Commented out are rejected quips
///
/// The metadata row lists ([unknownLength] to [unknownPublished]) sit in a
/// narrow column, which picks only the ones that fit it ([pickFittingQuip]).
abstract final class Quips {
  /// A book whose length the server does not know.
  static const unknownLength = [
    'time is just a concept',
    'a while',
    'several naps',
    'long enough',
    "who's counting?",
    'ask the narrator',
    'timeless',
    // 'it depends',
    'many teas',
    'a few commutes',
    'one long walk',
    'until it ends',
  ];

  /// A book whose file sizes the server does not know.
  static const unknownSize = [
    'weightless',
    'light as air',
    'featherweight',
    'a few bytes',
    'pocket-sized',
    'fits, probably',
    // 'no scale handy',
  ];

  /// A book whose audio format the server does not know.
  static const unknownFormat = [
    'Codec & Bitrate',
    // 'mystery format',
    // 'secret sauce',
    'some kind of audio',
    'sounds good',
  ];

  /// A book without a published date or year.
  static const unknownPublished = [
    'once upon a time',
    // 'ages ago',
    // 'lost to history',
    'a long time ago',
    'before it was cool',
    'not on record',
    'some year or other',
    'yesteryear',
  ];

  /// A book without a description.
  static const noDescription = [
    // 'Sorry, no description found',
    'No blurb. Judge it by its cover.',
    // "No spoilers: there's no description.",
    // 'The author let the story speak for itself.',
    'The blurb went missing. Press play to find out.',
    // "This one's a surprise.",
    'Nothing on the back cover.',
  ];

  /// A book without chapters.
  static const noChapters = [
    // 'No chapters found',
    'One long chapter. Brave.',
    'No chapters, just vibes.',
    'Start to finish, no stops.',
    'This book reads in one breath.',
  ];

  /// A library whose home page has no shelves.
  static const noShelves = [
    // 'No shelves to display',
    'Shelves are empty. Time to add some books.',
    // 'Nothing here yet. The shelves are waiting.',
    'Dusting the empty shelves…',
  ];

  /// A library with no genres or tags to browse.
  static const nothingToBrowse = [
    'No genres on these shelves yet. Search still works.',
    'Nothing sorted into genres here. Try a search.',
  ];

  /// An author, narrator, genre or tag with no books in this library.
  static const noBooksHere = [
    'Not a single book here yet.',
    'This shelf is waiting for its first book.',
  ];

  /// A search that found nothing.
  static const noSearchResults = [
    // 'No data found',
    'Nothing here. Try other words.',
    'Not a single book. Try another search.',
    // 'The shelves came up empty.',
  ];
}

/// One of [quips] at random.
String pickQuip(List<String> quips, [Random? random]) =>
    quips[(random ?? Random()).nextInt(quips.length)];

/// One of the [quips] whose [width] is at most [maxWidth], chosen by [roll]
/// (in `[0, 1)`), so the same roll keeps the same pick while the room stays
/// the same. When none fits, the narrowest.
String pickFittingQuip(
  List<String> quips, {
  required double roll,
  required double maxWidth,
  required double Function(String quip) width,
}) {
  final widths = {for (final quip in quips) quip: width(quip)};
  final fitting = [
    for (final MapEntry(key: quip, value: w) in widths.entries)
      if (w <= maxWidth) quip,
  ];
  if (fitting.isEmpty) {
    return widths.entries.reduce((a, b) => b.value < a.value ? b : a).key;
  }
  return fitting[(roll * fitting.length).floor().clamp(0, fitting.length - 1)];
}

/// One of [quips], kept while the widget lives so it does not change on
/// every rebuild.
String useQuip(List<String> quips) =>
    useMemoized(() => pickQuip(quips), [quips]);
