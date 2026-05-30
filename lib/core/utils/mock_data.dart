/// Shared mock data used across all screens until the backend is connected.
library;

class MockBook {
  final int id;
  final String title;
  final String authorName;
  final int authorId;
  final String description;
  final String genre;
  final int viewsCount;
  final int likesCount;
  final String coverColorHex;
  final bool isPremiumOnly;
  final double rating;
  final String? pdfUrl;

  const MockBook({
    required this.id,
    required this.title,
    required this.authorName,
    required this.authorId,
    required this.description,
    required this.genre,
    required this.viewsCount,
    required this.likesCount,
    required this.coverColorHex,
    required this.isPremiumOnly,
    required this.rating,
    this.pdfUrl,
  });

  String get formattedViews {
    if (viewsCount >= 1000000) return '${(viewsCount / 1000000).toStringAsFixed(1)}M';
    if (viewsCount >= 1000) return '${(viewsCount / 1000).toStringAsFixed(0)}K';
    return viewsCount.toString();
  }
}

class MockAuthor {
  final int id;
  final String name;
  final String bio;
  final int subscribersCount;
  final int viewsCount;
  final double earningsUsd;
  final String avatarColorHex;

  const MockAuthor({
    required this.id,
    required this.name,
    required this.bio,
    required this.subscribersCount,
    required this.viewsCount,
    required this.earningsUsd,
    required this.avatarColorHex,
  });

  String get formattedSubscribers {
    if (subscribersCount >= 1000000) return '${(subscribersCount / 1000000).toStringAsFixed(1)}M';
    if (subscribersCount >= 1000) return '${(subscribersCount / 1000).toStringAsFixed(0)}K';
    return subscribersCount.toString();
  }
}

class MockNotification {
  final int id;
  final String authorName;
  final String title;
  final String message;
  final bool isRead;
  final DateTime timestamp;

  const MockNotification({
    required this.id,
    required this.authorName,
    required this.title,
    required this.message,
    required this.isRead,
    required this.timestamp,
  });
}

class MockData {
  static const List<MockAuthor> authors = [
    MockAuthor(
      id: 1,
      name: 'Brandon Sanderson',
      bio: 'Epic fantasy novelist, creator of Mistborn, Stormlight Archive, and the Cosmere.',
      subscribersCount: 432500,
      viewsCount: 12500000,
      earningsUsd: 125000.0,
      avatarColorHex: '3B82F6',
    ),
    MockAuthor(
      id: 2,
      name: 'Ada Lovelace',
      bio: 'Pioneering mathematician and the world\'s first computer programmer.',
      subscribersCount: 85400,
      viewsCount: 2300000,
      earningsUsd: 23000.0,
      avatarColorHex: '0D9488',
    ),
    MockAuthor(
      id: 3,
      name: 'Sherlock Holmes',
      bio: 'Consulting detective from Baker Street. Expert observer and monograph author.',
      subscribersCount: 104000,
      viewsCount: 4800000,
      earningsUsd: 48000.0,
      avatarColorHex: 'DC2626',
    ),
  ];

  static const List<MockBook> books = [
    MockBook(
      id: 101,
      title: 'The Way of Kings',
      authorName: 'Brandon Sanderson',
      authorId: 1,
      description:
          'Roshar is a world of stone and storms. Uncanny tempests of incredible power sweep across the rocky terrain. Kaladin is a bridge runner, Dalinar is an old highprince, and Shallan is a scholar in desperate need of a mentor.',
      genre: 'Sci-Fi & Fantasy',
      viewsCount: 350020,
      likesCount: 45900,
      coverColorHex: '1E3A8A',
      isPremiumOnly: false,
      rating: 4.9,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
    MockBook(
      id: 102,
      title: 'Mistborn: The Final Empire',
      authorName: 'Brandon Sanderson',
      authorId: 1,
      description:
          'In a world where ash falls from the sky and mist dominates the night, a half-Skaa thief named Kelsier plans the ultimate heist: to overthrow the Lord Ruler, the immortal Emperor.',
      genre: 'Sci-Fi & Fantasy',
      viewsCount: 194830,
      likesCount: 28100,
      coverColorHex: '4F46E5',
      isPremiumOnly: true,
      rating: 4.8,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
    MockBook(
      id: 103,
      title: 'The Cybernetic Weaver',
      authorName: 'Ada Lovelace',
      authorId: 2,
      description:
          'A foundational treatise outlining how numerical computation, mechanized looms, and theoretical algebra merge into dynamic graphic patterns and logic loops.',
      genre: 'Tech & Science',
      viewsCount: 98450,
      likesCount: 12400,
      coverColorHex: '0D9488',
      isPremiumOnly: false,
      rating: 4.7,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
    MockBook(
      id: 104,
      title: 'A Study in Scarlet',
      authorName: 'Sherlock Holmes',
      authorId: 3,
      description:
          'Dr. John Watson returns from military service and meets the eccentric detective Sherlock Holmes at 221B Baker Street. Their first case together is a murder mystery.',
      genre: 'Mystery & Thriller',
      viewsCount: 159300,
      likesCount: 22700,
      coverColorHex: '991B1B',
      isPremiumOnly: true,
      rating: 4.7,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
    MockBook(
      id: 105,
      title: 'Words of Radiance',
      authorName: 'Brandon Sanderson',
      authorId: 1,
      description:
          'The Stormlight Archive continues with Shallan\'s path into the lost city of Urithiru and Kaladin\'s quest to protect Dalinar Kholin and his army.',
      genre: 'Sci-Fi & Fantasy',
      viewsCount: 280000,
      likesCount: 39500,
      coverColorHex: '312E81',
      isPremiumOnly: false,
      rating: 4.9,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
    MockBook(
      id: 106,
      title: 'On the Origin of Computing',
      authorName: 'Ada Lovelace',
      authorId: 2,
      description:
          'An exploration of the foundational ideas behind computation, from the mechanical engines of Babbage to the theoretical constructs of modern computing.',
      genre: 'Tech & Science',
      viewsCount: 67000,
      likesCount: 8900,
      coverColorHex: '065F46',
      isPremiumOnly: false,
      rating: 4.5,
      pdfUrl: 'https://www.africau.edu/images/default/sample.pdf',
    ),
  ];

  static List<MockNotification> get notifications => [
        MockNotification(
          id: 1,
          authorName: 'Brandon Sanderson',
          title: 'New Book Release! ✨',
          message:
              'Brandon Sanderson just released "Mistborn: The Final Empire"! Premium users read offline now.',
          isRead: false,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        MockNotification(
          id: 2,
          authorName: 'Brandon Sanderson',
          title: 'New Chapter Alert! 📖',
          message:
              'Brandon Sanderson published chapter "Chapter 2: Honor is Dead" of "The Way of Kings"!',
          isRead: true,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
        ),
        MockNotification(
          id: 3,
          authorName: 'Ada Lovelace',
          title: 'New Chapter Alert! 📖',
          message: 'Ada Lovelace published chapter "Chapter 2: Of Binary Logic" of "The Cybernetic Weaver"!',
          isRead: true,
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
        ),
      ];

  static const List<String> genres = [
    'All',
    'Sci-Fi & Fantasy',
    'Mystery & Thriller',
    'Tech & Science',
    'Romance',
    'History',
  ];

  static MockBook? findById(int id) {
    try {
      return books.firstWhere((b) => b.id == id);
    } catch (_) {
      return null;
    }
  }

  static MockAuthor? findAuthorById(int id) {
    try {
      return authors.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }
}
