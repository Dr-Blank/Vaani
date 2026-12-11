import 'package:material_ui/material_ui.dart';

/// Keyword rules, most specific first: "science fiction" must win over
/// "science" and "fiction", "true crime" over "crime".
const _rules = <(List<String>, IconData)>[
  (
    ['sci-fi', 'science fiction', 'scifi', 'space opera', 'cyberpunk'],
    Icons.rocket_launch_outlined,
  ),
  (['litrpg', 'gamelit', 'gaming'], Icons.sports_esports_outlined),
  (['fantasy', 'magic', 'fairy'], Icons.auto_awesome_outlined),
  (['horror', 'ghost', 'paranormal', 'supernatural'], Icons.dark_mode_outlined),
  (['true crime'], Icons.gavel_outlined),
  (['mystery', 'detective', 'crime', 'noir'], Icons.fingerprint),
  (['thriller', 'suspense', 'espionage', 'spy'], Icons.visibility_outlined),
  (['romance', 'love'], Icons.favorite_outline),
  (
    ['humor', 'humour', 'comedy', 'satire'],
    Icons.sentiment_very_satisfied_outlined,
  ),
  (['drama', 'theatre', 'theater', 'plays'], Icons.theater_comedy_outlined),
  (['poetry', 'poems'], Icons.edit_note),
  (['classic'], Icons.account_balance_outlined),
  (['historical', 'history'], Icons.history_edu_outlined),
  (['war', 'military'], Icons.military_tech_outlined),
  (['biography', 'memoir', 'autobiography'], Icons.person_outline),
  (['adventure', 'action', 'western'], Icons.explore_outlined),
  (['children', 'kids', 'picture book'], Icons.toys_outlined),
  (['young adult', 'teen', 'ya'], Icons.backpack_outlined),
  (
    ['science', 'physics', 'chemistry', 'biology', 'nature'],
    Icons.science_outlined,
  ),
  (['technology', 'computer', 'programming'], Icons.memory),
  (
    ['business', 'management', 'economics', 'finance', 'money'],
    Icons.business_center_outlined,
  ),
  (
    ['self-help', 'self help', 'personal development', 'productivity'],
    Icons.self_improvement,
  ),
  (['psychology', 'mind'], Icons.psychology_outlined),
  (['philosophy'], Icons.psychology_alt_outlined),
  (['religion', 'spirituality', 'christian', 'faith'], Icons.spa_outlined),
  (['health', 'fitness', 'diet', 'wellness'], Icons.fitness_center),
  (['cooking', 'food'], Icons.restaurant_outlined),
  (['travel'], Icons.travel_explore),
  (['politics', 'society', 'current affairs', 'social'], Icons.public),
  (['education', 'learning', 'language'], Icons.school_outlined),
  (['music'], Icons.music_note_outlined),
  (['art', 'design', 'photography'], Icons.palette_outlined),
  (['sport'], Icons.sports_soccer_outlined),
  (['animals', 'pets'], Icons.pets_outlined),
  (['fiction', 'novel', 'literature'], Icons.menu_book_outlined),
];

/// Short keywords that would hit inside other words ("ya" in "ayahuasca",
/// "war" in "software", "art" in "start"), so they match whole words only.
const _wholeWord = {'ya', 'war', 'art', 'mind', 'love', 'spy', 'teen'};

/// An icon for a genre name; free text on most servers, so matched by
/// keyword, with a generic book icon when nothing fits.
IconData genreIcon(String genre) {
  final name = genre.toLowerCase();
  final words = name.split(RegExp(r'[^a-z0-9]+')).toSet();
  for (final (keywords, icon) in _rules) {
    for (final keyword in keywords) {
      final hit = _wholeWord.contains(keyword)
          ? words.contains(keyword)
          : name.contains(keyword);
      if (hit) return icon;
    }
  }
  return Icons.local_library_outlined;
}
