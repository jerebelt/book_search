import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/domain/entities/book.dart';

part 'book_model.freezed.dart';
part 'book_model.g.dart';

@freezed
abstract class BookModel with _$BookModel {
  const BookModel._();

  const factory BookModel({
    required String id,
    required VolumeInfoModel volumeInfo,
  }) = _BookModel;

  factory BookModel.fromJson(Map<String, dynamic> json) =>
      _$BookModelFromJson(json);

  Book toEntity() {
    final rawThumbnail =
        volumeInfo.imageLinks?.thumbnail ??
        volumeInfo.imageLinks?.smallThumbnail;
    final secureCoverUrl = rawThumbnail?.replaceFirst('http://', 'https://');

    int? year;
    if (volumeInfo.publishedDate != null &&
        volumeInfo.publishedDate!.length >= 4) {
      year = int.tryParse(volumeInfo.publishedDate!.substring(0, 4));
    }

    return Book(
      id: id,
      title: volumeInfo.title,
      subtitle: volumeInfo.subtitle,
      authors: volumeInfo.authors ?? const [],
      description: volumeInfo.description,
      publishYear: year,
      pageCount: volumeInfo.pageCount,
      coverUrl: secureCoverUrl,
      categories: volumeInfo.categories ?? const [],
      rating: volumeInfo.averageRating ?? 0.0,
      ratingsCount: volumeInfo.ratingsCount ?? 0,
    );
  }
}

@freezed
abstract class VolumeInfoModel with _$VolumeInfoModel {
  const factory VolumeInfoModel({
    required String title,
    String? subtitle,
    List<String>? authors,
    String? publisher,
    String? publishedDate,
    String? description,
    int? pageCount,
    List<String>? categories,
    double? averageRating,
    int? ratingsCount,
    ImageLinksModel? imageLinks,
  }) = _VolumeInfoModel;

  factory VolumeInfoModel.fromJson(Map<String, dynamic> json) =>
      _$VolumeInfoModelFromJson(json);
}

@freezed
abstract class ImageLinksModel with _$ImageLinksModel {
  const factory ImageLinksModel({String? smallThumbnail, String? thumbnail}) =
      _ImageLinksModel;

  factory ImageLinksModel.fromJson(Map<String, dynamic> json) =>
      _$ImageLinksModelFromJson(json);
}
