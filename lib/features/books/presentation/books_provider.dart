import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lumina_books/core/utils/mock_data.dart';

// ─── Books State ───────────────────────────────────────────────────────────────
class BooksState {
  final List<MockBook> books;
  final List<MockBook> searchResults;
  final String searchQuery;
  final String selectedGenre;
  final Set<int> likedBookIds;
  final Set<int> followedAuthorIds;
  final bool isLoading;

  const BooksState({
    this.books = const [],
    this.searchResults = const [],
    this.searchQuery = '',
    this.selectedGenre = 'All',
    this.likedBookIds = const {},
    this.followedAuthorIds = const {},
    this.isLoading = false,
  });

  List<MockBook> get trending =>
      List.of(books)..sort((a, b) => b.viewsCount.compareTo(a.viewsCount));

  List<MockBook> get recommendations {
    if (books.isEmpty) return [];
    return books.map((book) {
      final authorBonus = followedAuthorIds.contains(book.authorId) ? 10.0 : 0.0;
      final viewsBonus = (book.viewsCount / 25000.0).clamp(0.0, 5.0);
      final score = authorBonus + book.rating * 2.0 + viewsBonus;
      return (book, score);
    }).toList()
      ..sort((a, b) => b.$2.compareTo(a.$2));
  }

  List<MockBook> get filteredBooks {
    if (selectedGenre == 'All') return books;
    return books.where((b) => b.genre == selectedGenre).toList();
  }

  BooksState copyWith({
    List<MockBook>? books,
    List<MockBook>? searchResults,
    String? searchQuery,
    String? selectedGenre,
    Set<int>? likedBookIds,
    Set<int>? followedAuthorIds,
    bool? isLoading,
  }) {
    return BooksState(
      books: books ?? this.books,
      searchResults: searchResults ?? this.searchResults,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedGenre: selectedGenre ?? this.selectedGenre,
      likedBookIds: likedBookIds ?? this.likedBookIds,
      followedAuthorIds: followedAuthorIds ?? this.followedAuthorIds,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// ─── Books Notifier ────────────────────────────────────────────────────────────
class BooksNotifier extends Notifier<BooksState> {
  @override
  BooksState build() {
    // Pre-follow author 1 (Brandon Sanderson) to match the Kotlin seed data
    return BooksState(
      books: MockData.books,
      followedAuthorIds: {1},
    );
  }

  void search(String query) {
    final q = query.trim().toLowerCase();
    final results = q.isEmpty
        ? <MockBook>[]
        : state.books.where((b) {
            return b.title.toLowerCase().contains(q) ||
                b.authorName.toLowerCase().contains(q) ||
                b.genre.toLowerCase().contains(q);
          }).toList();

    state = state.copyWith(searchQuery: query, searchResults: results);
  }

  void selectGenre(String genre) => state = state.copyWith(selectedGenre: genre);

  void likeBook(int bookId) {
    final updated = Set<int>.from(state.likedBookIds);
    updated.contains(bookId) ? updated.remove(bookId) : updated.add(bookId);
    state = state.copyWith(likedBookIds: updated);
  }

  void toggleFollow(int authorId) {
    final updated = Set<int>.from(state.followedAuthorIds);
    updated.contains(authorId) ? updated.remove(authorId) : updated.add(authorId);
    state = state.copyWith(followedAuthorIds: updated);
  }

  bool isFollowing(int authorId) => state.followedAuthorIds.contains(authorId);
  bool isLiked(int bookId) => state.likedBookIds.contains(bookId);
}

// ─── Provider ─────────────────────────────────────────────────────────────────
final booksProvider = NotifierProvider<BooksNotifier, BooksState>(BooksNotifier.new);

// ─── Convenience Derived Providers ────────────────────────────────────────────
final searchQueryProvider = Provider<String>((ref) => ref.watch(booksProvider).searchQuery);
final selectedGenreProvider = Provider<String>((ref) => ref.watch(booksProvider).selectedGenre);
