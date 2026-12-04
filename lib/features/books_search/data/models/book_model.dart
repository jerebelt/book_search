import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
    required String key,
    required String title,
    String? type,
    String? subtitle,
    @JsonKey(name: 'author_key') List<String>? authorKey,
    @JsonKey(name: 'author_name') List<String>? authorName,
    @JsonKey(name: 'first_publish_year') int? firstPublishYear,
    @JsonKey(name: 'edition_count') int? editionCount,
    @JsonKey(name: 'cover_i') int? coverI,
    @JsonKey(name: 'cover_edition_key') String? coverEditionKey,
    List<String>? isbn,
    List<String>? language,
    @JsonKey(name: 'number_of_pages_median') int? numberOfPagesMedian,
    List<String>? subject,
    @JsonKey(name: 'ratings_average') double? ratingsAverage,
    @JsonKey(name: 'ratings_count') int? ratingsCount,
    @JsonKey(name: 'want_to_read_count') int? wantToReadCount,
    @JsonKey(name: 'currently_reading_count') int? currentlyReadingCount,
    @JsonKey(name: 'already_read_count') int? alreadyReadCount,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Book toEntity() {
    return Book(
      key: key,
      type: type ?? '',
      title: title,
      subtitle: subtitle ?? '',
      authorKey: authorKey ?? [],
      authorName: authorName ?? [],
      firstPublishYear: firstPublishYear ?? -1,
      editionCount: editionCount ?? -1,
      coverI: coverI ?? -1,
      coverEditionKey: coverEditionKey ?? '',
      isbn: isbn ?? [],
      language: language ?? [],
      numberOfPagesMedian: numberOfPagesMedian ?? -1,
      subject: subject ?? [],
      ratingsAverage: ratingsAverage ?? -1,
      ratingsCount: ratingsCount ?? -1,
      wantToReadCount: wantToReadCount ?? -1,
      currentlyReadingCount: currentlyReadingCount ?? -1,
      alreadyReadCount: alreadyReadCount ?? -1,
    );
  }
}
