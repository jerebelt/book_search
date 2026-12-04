// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'book_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BookModel _$BookModelFromJson(Map<String, dynamic> json) => _BookModel(
  key: json['key'] as String,
  title: json['title'] as String,
  type: json['type'] as String?,
  subtitle: json['subtitle'] as String?,
  authorKey: (json['author_key'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  authorName: (json['author_name'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  firstPublishYear: (json['first_publish_year'] as num?)?.toInt(),
  editionCount: (json['edition_count'] as num?)?.toInt(),
  coverI: (json['cover_i'] as num?)?.toInt(),
  coverEditionKey: json['cover_edition_key'] as String?,
  isbn: (json['isbn'] as List<dynamic>?)?.map((e) => e as String).toList(),
  language: (json['language'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  numberOfPagesMedian: (json['number_of_pages_median'] as num?)?.toInt(),
  subject: (json['subject'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  ratingsAverage: (json['ratings_average'] as num?)?.toDouble(),
  ratingsCount: (json['ratings_count'] as num?)?.toInt(),
  wantToReadCount: (json['want_to_read_count'] as num?)?.toInt(),
  currentlyReadingCount: (json['currently_reading_count'] as num?)?.toInt(),
  alreadyReadCount: (json['already_read_count'] as num?)?.toInt(),
);

Map<String, dynamic> _$BookModelToJson(_BookModel instance) =>
    <String, dynamic>{
      'key': instance.key,
      'title': instance.title,
      'type': instance.type,
      'subtitle': instance.subtitle,
      'author_key': instance.authorKey,
      'author_name': instance.authorName,
      'first_publish_year': instance.firstPublishYear,
      'edition_count': instance.editionCount,
      'cover_i': instance.coverI,
      'cover_edition_key': instance.coverEditionKey,
      'isbn': instance.isbn,
      'language': instance.language,
      'number_of_pages_median': instance.numberOfPagesMedian,
      'subject': instance.subject,
      'ratings_average': instance.ratingsAverage,
      'ratings_count': instance.ratingsCount,
      'want_to_read_count': instance.wantToReadCount,
      'currently_reading_count': instance.currentlyReadingCount,
      'already_read_count': instance.alreadyReadCount,
    };
