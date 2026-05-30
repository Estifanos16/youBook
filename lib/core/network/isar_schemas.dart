import 'package:isar/isar.dart';

part 'isar_schemas.g.dart';

@collection
class IsarBook {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int backendId;

  late String title;
  late int authorId;
  late String authorName;
  late String description;
  late String genre;
  late int viewsCount;
  late int likesCount;
  late String coverColorHex;
  late bool isPremiumOnly;
  late double rating;
  late int timestamp;
  String? s3PdfKey;

  // Offline cache management
  late bool isDownloaded = false;
  String? localFilePath;
}

@collection
class IsarAuthor {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int backendId;

  late String name;
  late String bio;
  late int subscribersCount;
  late int viewsCount;
  late double earningsUsd;
  late String avatarColorHex;
}

@collection
class IsarChapter {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int backendId;

  @Index()
  late int bookId;

  late String title;
  late String content;
  late int timestamp;
}

@collection
class IsarNotification {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int backendId;

  late int authorId;
  late String authorName;
  late String title;
  late String message;
  late int timestamp;
  late bool isRead;
}

@collection
class IsarProfile {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late int backendId;

  late String name;
  late String email;
  late bool isPremium;
  late int streakDays;
  late bool registeredAsAuthor;
  late double balanceUsd;
}
