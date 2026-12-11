import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vaani/shared/genre_icon.dart';

void main() {
  test('the specific rule wins over a general one', () {
    expect(genreIcon('Science Fiction'), Icons.rocket_launch_outlined);
    expect(genreIcon('Historical Fiction'), Icons.history_edu_outlined);
    expect(genreIcon('True Crime'), Icons.gavel_outlined);
  });

  test('plain fiction gets the book icon', () {
    expect(genreIcon('Fiction'), Icons.menu_book_outlined);
  });

  test('short keywords match whole words only', () {
    expect(genreIcon('YA'), Icons.backpack_outlined);
    expect(genreIcon('Ayahuasca'), Icons.local_library_outlined);
    expect(genreIcon('Software'), Icons.local_library_outlined);
  });

  test('an unknown genre gets the generic icon', () {
    expect(genreIcon('Zzyzx'), Icons.local_library_outlined);
  });
}
