import 'package:vaani_domain/vaani_domain.dart';

extension ChapterDuration on Chapter {
  Duration get duration => end - start;
}
