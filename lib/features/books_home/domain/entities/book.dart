import 'package:equatable/equatable.dart';

enum Categories {
  terror,
  romance,
  scifi,
  bio,
  fantasy,
  novels;

  String get name {
    switch (this) {
      case Categories.terror:
        return 'Terror';
      case Categories.romance:
        return 'Romance';
      case Categories.scifi:
        return 'Scifi';
      case Categories.bio:
        return 'Bio';
      case Categories.fantasy:
        return 'Fantasy';
      case Categories.novels:
        return 'Novels';
    }
  }
}

class Book extends Equatable {
  final String key;
  final String type;
  final String title;
  final String subtitle;
  final List<String> authorKey;
  final List<String> authorName;
  final int firstPublishYear;
  final int editionCount;
  final int coverI;
  final String coverEditionKey;
  final List<String> isbn;
  final List<String> language;
  final int numberOfPagesMedian;
  final List<String> subject;
  final double ratingsAverage;
  final int ratingsCount;
  final int wantToReadCount;
  final int currentlyReadingCount;
  final int alreadyReadCount;

  const new({
    required this.key,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.authorKey,
    required this.authorName,
    required this.firstPublishYear,
    required this.editionCount,
    required this.coverI,
    required this.coverEditionKey,
    required this.isbn,
    required this.language,
    required this.numberOfPagesMedian,
    required this.subject,
    required this.ratingsAverage,
    required this.ratingsCount,
    required this.wantToReadCount,
    required this.currentlyReadingCount,
    required this.alreadyReadCount,
  });

  @override
  List<Object?> get props => [
    key,
    type,
    title,
    subtitle,
    authorKey,
    authorName,
    firstPublishYear,
    editionCount,
    coverI,
    coverEditionKey,
    isbn,
    language,
    numberOfPagesMedian,
    subject,
    ratingsAverage,
    ratingsCount,
    wantToReadCount,
    currentlyReadingCount,
    alreadyReadCount,
  ];
}
