import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:vaani/shared/widgets/shelves/home_shelf.dart';
import 'package:vaani_domain/vaani_domain.dart' show Author, AuthorShelf;

/// A shelf that displays Authors on the home page
class AuthorHomeShelf extends HookConsumerWidget {
  const AuthorHomeShelf({super.key, required this.shelf, required this.title});

  final String title;
  final AuthorShelf shelf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SimpleHomeShelf(
      title: title,
      children: shelf.entries
          .map((author) => AuthorOnShelf(author: author))
          .toList(),
    );
  }
}

// a widget to display a item on the shelf
class AuthorOnShelf extends HookConsumerWidget {
  const AuthorOnShelf({super.key, required this.author});

  final Author author;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final coverImage = ref.watch(coverImageProvider(item));

    return Container(
      margin: const EdgeInsets.only(right: 10, bottom: 10),
      constraints: const BoxConstraints(maxWidth: 100),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: AspectRatio(
              aspectRatio: 1,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 50),
                // child: coverImage.when(
                //   data: (image) {
                //     return Image.memory(image, fit: BoxFit.cover);
                //   },
                //   loading: () {
                //     return const Center(child: CircularProgressIndicator());
                //   },
                //   error: (error, stack) {
                //     return const Icon(Icons.error);
                //   },
                // ),
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(5),
            child: Text(
              author.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
