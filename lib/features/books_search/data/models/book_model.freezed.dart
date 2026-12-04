// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'book_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookModel {

 String get key; String get title; String? get type; String? get subtitle;@JsonKey(name: 'author_key') List<String>? get authorKey;@JsonKey(name: 'author_name') List<String>? get authorName;@JsonKey(name: 'first_publish_year') int? get firstPublishYear;@JsonKey(name: 'edition_count') int? get editionCount;@JsonKey(name: 'cover_i') int? get coverI;@JsonKey(name: 'cover_edition_key') String? get coverEditionKey; List<String>? get isbn; List<String>? get language;@JsonKey(name: 'number_of_pages_median') int? get numberOfPagesMedian; List<String>? get subject;@JsonKey(name: 'ratings_average') double? get ratingsAverage;@JsonKey(name: 'ratings_count') int? get ratingsCount;@JsonKey(name: 'want_to_read_count') int? get wantToReadCount;@JsonKey(name: 'currently_reading_count') int? get currentlyReadingCount;@JsonKey(name: 'already_read_count') int? get alreadyReadCount;
/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookModelCopyWith<BookModel> get copyWith => _$BookModelCopyWithImpl<BookModel>(this as BookModel, _$identity);

  /// Serializes this BookModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookModel&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&const DeepCollectionEquality().equals(other.authorKey, _this.authorKey)&&const DeepCollectionEquality().equals(other.authorName, _this.authorName)&&(identical(other.firstPublishYear, _this.firstPublishYear) || other.firstPublishYear == _this.firstPublishYear)&&(identical(other.editionCount, _this.editionCount) || other.editionCount == _this.editionCount)&&(identical(other.coverI, _this.coverI) || other.coverI == _this.coverI)&&(identical(other.coverEditionKey, _this.coverEditionKey) || other.coverEditionKey == _this.coverEditionKey)&&const DeepCollectionEquality().equals(other.isbn, _this.isbn)&&const DeepCollectionEquality().equals(other.language, _this.language)&&(identical(other.numberOfPagesMedian, _this.numberOfPagesMedian) || other.numberOfPagesMedian == _this.numberOfPagesMedian)&&const DeepCollectionEquality().equals(other.subject, _this.subject)&&(identical(other.ratingsAverage, _this.ratingsAverage) || other.ratingsAverage == _this.ratingsAverage)&&(identical(other.ratingsCount, _this.ratingsCount) || other.ratingsCount == _this.ratingsCount)&&(identical(other.wantToReadCount, _this.wantToReadCount) || other.wantToReadCount == _this.wantToReadCount)&&(identical(other.currentlyReadingCount, _this.currentlyReadingCount) || other.currentlyReadingCount == _this.currentlyReadingCount)&&(identical(other.alreadyReadCount, _this.alreadyReadCount) || other.alreadyReadCount == _this.alreadyReadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookModel;
  return Object.hashAll([runtimeType,_this.key,_this.title,_this.type,_this.subtitle,const DeepCollectionEquality().hash(_this.authorKey),const DeepCollectionEquality().hash(_this.authorName),_this.firstPublishYear,_this.editionCount,_this.coverI,_this.coverEditionKey,const DeepCollectionEquality().hash(_this.isbn),const DeepCollectionEquality().hash(_this.language),_this.numberOfPagesMedian,const DeepCollectionEquality().hash(_this.subject),_this.ratingsAverage,_this.ratingsCount,_this.wantToReadCount,_this.currentlyReadingCount,_this.alreadyReadCount]);
}

@override
String toString() {
  final _this = this as BookModel;
  return 'BookModel(key: ${_this.key}, title: ${_this.title}, type: ${_this.type}, subtitle: ${_this.subtitle}, authorKey: ${_this.authorKey}, authorName: ${_this.authorName}, firstPublishYear: ${_this.firstPublishYear}, editionCount: ${_this.editionCount}, coverI: ${_this.coverI}, coverEditionKey: ${_this.coverEditionKey}, isbn: ${_this.isbn}, language: ${_this.language}, numberOfPagesMedian: ${_this.numberOfPagesMedian}, subject: ${_this.subject}, ratingsAverage: ${_this.ratingsAverage}, ratingsCount: ${_this.ratingsCount}, wantToReadCount: ${_this.wantToReadCount}, currentlyReadingCount: ${_this.currentlyReadingCount}, alreadyReadCount: ${_this.alreadyReadCount})';
}


}

/// @nodoc
abstract mixin class $BookModelCopyWith<$Res>  {
  factory $BookModelCopyWith(BookModel value, $Res Function(BookModel) _then) = _$BookModelCopyWithImpl;
@useResult
$Res call({
 String key, String title, String? type, String? subtitle,@JsonKey(name: 'author_key') List<String>? authorKey,@JsonKey(name: 'author_name') List<String>? authorName,@JsonKey(name: 'first_publish_year') int? firstPublishYear,@JsonKey(name: 'edition_count') int? editionCount,@JsonKey(name: 'cover_i') int? coverI,@JsonKey(name: 'cover_edition_key') String? coverEditionKey, List<String>? isbn, List<String>? language,@JsonKey(name: 'number_of_pages_median') int? numberOfPagesMedian, List<String>? subject,@JsonKey(name: 'ratings_average') double? ratingsAverage,@JsonKey(name: 'ratings_count') int? ratingsCount,@JsonKey(name: 'want_to_read_count') int? wantToReadCount,@JsonKey(name: 'currently_reading_count') int? currentlyReadingCount,@JsonKey(name: 'already_read_count') int? alreadyReadCount
});




}
/// @nodoc
class _$BookModelCopyWithImpl<$Res>
    implements $BookModelCopyWith<$Res> {
  _$BookModelCopyWithImpl(this._self, this._then);

  final BookModel _self;
  final $Res Function(BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? title = null,Object? type = freezed,Object? subtitle = freezed,Object? authorKey = freezed,Object? authorName = freezed,Object? firstPublishYear = freezed,Object? editionCount = freezed,Object? coverI = freezed,Object? coverEditionKey = freezed,Object? isbn = freezed,Object? language = freezed,Object? numberOfPagesMedian = freezed,Object? subject = freezed,Object? ratingsAverage = freezed,Object? ratingsCount = freezed,Object? wantToReadCount = freezed,Object? currentlyReadingCount = freezed,Object? alreadyReadCount = freezed,}) {
  return _then(BookModel(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authorKey: freezed == authorKey ? _self.authorKey : authorKey // ignore: cast_nullable_to_non_nullable
as List<String>?,authorName: freezed == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as List<String>?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,editionCount: freezed == editionCount ? _self.editionCount : editionCount // ignore: cast_nullable_to_non_nullable
as int?,coverI: freezed == coverI ? _self.coverI : coverI // ignore: cast_nullable_to_non_nullable
as int?,coverEditionKey: freezed == coverEditionKey ? _self.coverEditionKey : coverEditionKey // ignore: cast_nullable_to_non_nullable
as String?,isbn: freezed == isbn ? _self.isbn : isbn // ignore: cast_nullable_to_non_nullable
as List<String>?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as List<String>?,numberOfPagesMedian: freezed == numberOfPagesMedian ? _self.numberOfPagesMedian : numberOfPagesMedian // ignore: cast_nullable_to_non_nullable
as int?,subject: freezed == subject ? _self.subject : subject // ignore: cast_nullable_to_non_nullable
as List<String>?,ratingsAverage: freezed == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double?,ratingsCount: freezed == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int?,wantToReadCount: freezed == wantToReadCount ? _self.wantToReadCount : wantToReadCount // ignore: cast_nullable_to_non_nullable
as int?,currentlyReadingCount: freezed == currentlyReadingCount ? _self.currentlyReadingCount : currentlyReadingCount // ignore: cast_nullable_to_non_nullable
as int?,alreadyReadCount: freezed == alreadyReadCount ? _self.alreadyReadCount : alreadyReadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookModel].
extension BookModelPatterns on BookModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookModel value)  $default,){
final _that = this;
switch (_that) {
case _BookModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String title,  String? type,  String? subtitle, @JsonKey(name: 'author_key')  List<String>? authorKey, @JsonKey(name: 'author_name')  List<String>? authorName, @JsonKey(name: 'first_publish_year')  int? firstPublishYear, @JsonKey(name: 'edition_count')  int? editionCount, @JsonKey(name: 'cover_i')  int? coverI, @JsonKey(name: 'cover_edition_key')  String? coverEditionKey,  List<String>? isbn,  List<String>? language, @JsonKey(name: 'number_of_pages_median')  int? numberOfPagesMedian,  List<String>? subject, @JsonKey(name: 'ratings_average')  double? ratingsAverage, @JsonKey(name: 'ratings_count')  int? ratingsCount, @JsonKey(name: 'want_to_read_count')  int? wantToReadCount, @JsonKey(name: 'currently_reading_count')  int? currentlyReadingCount, @JsonKey(name: 'already_read_count')  int? alreadyReadCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.key,_that.title,_that.type,_that.subtitle,_that.authorKey,_that.authorName,_that.firstPublishYear,_that.editionCount,_that.coverI,_that.coverEditionKey,_that.isbn,_that.language,_that.numberOfPagesMedian,_that.subject,_that.ratingsAverage,_that.ratingsCount,_that.wantToReadCount,_that.currentlyReadingCount,_that.alreadyReadCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String title,  String? type,  String? subtitle, @JsonKey(name: 'author_key')  List<String>? authorKey, @JsonKey(name: 'author_name')  List<String>? authorName, @JsonKey(name: 'first_publish_year')  int? firstPublishYear, @JsonKey(name: 'edition_count')  int? editionCount, @JsonKey(name: 'cover_i')  int? coverI, @JsonKey(name: 'cover_edition_key')  String? coverEditionKey,  List<String>? isbn,  List<String>? language, @JsonKey(name: 'number_of_pages_median')  int? numberOfPagesMedian,  List<String>? subject, @JsonKey(name: 'ratings_average')  double? ratingsAverage, @JsonKey(name: 'ratings_count')  int? ratingsCount, @JsonKey(name: 'want_to_read_count')  int? wantToReadCount, @JsonKey(name: 'currently_reading_count')  int? currentlyReadingCount, @JsonKey(name: 'already_read_count')  int? alreadyReadCount)  $default,) {final _that = this;
switch (_that) {
case _BookModel():
return $default(_that.key,_that.title,_that.type,_that.subtitle,_that.authorKey,_that.authorName,_that.firstPublishYear,_that.editionCount,_that.coverI,_that.coverEditionKey,_that.isbn,_that.language,_that.numberOfPagesMedian,_that.subject,_that.ratingsAverage,_that.ratingsCount,_that.wantToReadCount,_that.currentlyReadingCount,_that.alreadyReadCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String title,  String? type,  String? subtitle, @JsonKey(name: 'author_key')  List<String>? authorKey, @JsonKey(name: 'author_name')  List<String>? authorName, @JsonKey(name: 'first_publish_year')  int? firstPublishYear, @JsonKey(name: 'edition_count')  int? editionCount, @JsonKey(name: 'cover_i')  int? coverI, @JsonKey(name: 'cover_edition_key')  String? coverEditionKey,  List<String>? isbn,  List<String>? language, @JsonKey(name: 'number_of_pages_median')  int? numberOfPagesMedian,  List<String>? subject, @JsonKey(name: 'ratings_average')  double? ratingsAverage, @JsonKey(name: 'ratings_count')  int? ratingsCount, @JsonKey(name: 'want_to_read_count')  int? wantToReadCount, @JsonKey(name: 'currently_reading_count')  int? currentlyReadingCount, @JsonKey(name: 'already_read_count')  int? alreadyReadCount)?  $default,) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.key,_that.title,_that.type,_that.subtitle,_that.authorKey,_that.authorName,_that.firstPublishYear,_that.editionCount,_that.coverI,_that.coverEditionKey,_that.isbn,_that.language,_that.numberOfPagesMedian,_that.subject,_that.ratingsAverage,_that.ratingsCount,_that.wantToReadCount,_that.currentlyReadingCount,_that.alreadyReadCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookModel extends BookModel {
  const _BookModel({required this.key, required this.title, this.type, this.subtitle, @JsonKey(name: 'author_key')  List<String>? authorKey, @JsonKey(name: 'author_name')  List<String>? authorName, @JsonKey(name: 'first_publish_year') this.firstPublishYear, @JsonKey(name: 'edition_count') this.editionCount, @JsonKey(name: 'cover_i') this.coverI, @JsonKey(name: 'cover_edition_key') this.coverEditionKey,  List<String>? isbn,  List<String>? language, @JsonKey(name: 'number_of_pages_median') this.numberOfPagesMedian,  List<String>? subject, @JsonKey(name: 'ratings_average') this.ratingsAverage, @JsonKey(name: 'ratings_count') this.ratingsCount, @JsonKey(name: 'want_to_read_count') this.wantToReadCount, @JsonKey(name: 'currently_reading_count') this.currentlyReadingCount, @JsonKey(name: 'already_read_count') this.alreadyReadCount}): _authorKey = authorKey,_authorName = authorName,_isbn = isbn,_language = language,_subject = subject,super._();
  factory _BookModel.fromJson(Map<String, dynamic> json) => _$BookModelFromJson(json);

@override final  String key;
@override final  String title;
@override final  String? type;
@override final  String? subtitle;
 final  List<String>? _authorKey;
@override@JsonKey(name: 'author_key') List<String>? get authorKey {
  final value = _authorKey;
  if (value == null) return null;
  if (_authorKey is EqualUnmodifiableListView) return _authorKey;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _authorName;
@override@JsonKey(name: 'author_name') List<String>? get authorName {
  final value = _authorName;
  if (value == null) return null;
  if (_authorName is EqualUnmodifiableListView) return _authorName;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'first_publish_year') final  int? firstPublishYear;
@override@JsonKey(name: 'edition_count') final  int? editionCount;
@override@JsonKey(name: 'cover_i') final  int? coverI;
@override@JsonKey(name: 'cover_edition_key') final  String? coverEditionKey;
 final  List<String>? _isbn;
@override List<String>? get isbn {
  final value = _isbn;
  if (value == null) return null;
  if (_isbn is EqualUnmodifiableListView) return _isbn;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _language;
@override List<String>? get language {
  final value = _language;
  if (value == null) return null;
  if (_language is EqualUnmodifiableListView) return _language;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'number_of_pages_median') final  int? numberOfPagesMedian;
 final  List<String>? _subject;
@override List<String>? get subject {
  final value = _subject;
  if (value == null) return null;
  if (_subject is EqualUnmodifiableListView) return _subject;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'ratings_average') final  double? ratingsAverage;
@override@JsonKey(name: 'ratings_count') final  int? ratingsCount;
@override@JsonKey(name: 'want_to_read_count') final  int? wantToReadCount;
@override@JsonKey(name: 'currently_reading_count') final  int? currentlyReadingCount;
@override@JsonKey(name: 'already_read_count') final  int? alreadyReadCount;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookModelCopyWith<_BookModel> get copyWith => __$BookModelCopyWithImpl<_BookModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookModel&&(identical(other.key, key) || other.key == key)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.authorKey, _authorKey)&&const DeepCollectionEquality().equals(other.authorName, _authorName)&&(identical(other.firstPublishYear, firstPublishYear) || other.firstPublishYear == firstPublishYear)&&(identical(other.editionCount, editionCount) || other.editionCount == editionCount)&&(identical(other.coverI, coverI) || other.coverI == coverI)&&(identical(other.coverEditionKey, coverEditionKey) || other.coverEditionKey == coverEditionKey)&&const DeepCollectionEquality().equals(other.isbn, _isbn)&&const DeepCollectionEquality().equals(other.language, _language)&&(identical(other.numberOfPagesMedian, numberOfPagesMedian) || other.numberOfPagesMedian == numberOfPagesMedian)&&const DeepCollectionEquality().equals(other.subject, _subject)&&(identical(other.ratingsAverage, ratingsAverage) || other.ratingsAverage == ratingsAverage)&&(identical(other.ratingsCount, ratingsCount) || other.ratingsCount == ratingsCount)&&(identical(other.wantToReadCount, wantToReadCount) || other.wantToReadCount == wantToReadCount)&&(identical(other.currentlyReadingCount, currentlyReadingCount) || other.currentlyReadingCount == currentlyReadingCount)&&(identical(other.alreadyReadCount, alreadyReadCount) || other.alreadyReadCount == alreadyReadCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,key,title,type,subtitle,const DeepCollectionEquality().hash(_authorKey),const DeepCollectionEquality().hash(_authorName),firstPublishYear,editionCount,coverI,coverEditionKey,const DeepCollectionEquality().hash(_isbn),const DeepCollectionEquality().hash(_language),numberOfPagesMedian,const DeepCollectionEquality().hash(_subject),ratingsAverage,ratingsCount,wantToReadCount,currentlyReadingCount,alreadyReadCount]);
}

@override
String toString() {
    return 'BookModel(key: $key, title: $title, type: $type, subtitle: $subtitle, authorKey: $authorKey, authorName: $authorName, firstPublishYear: $firstPublishYear, editionCount: $editionCount, coverI: $coverI, coverEditionKey: $coverEditionKey, isbn: $isbn, language: $language, numberOfPagesMedian: $numberOfPagesMedian, subject: $subject, ratingsAverage: $ratingsAverage, ratingsCount: $ratingsCount, wantToReadCount: $wantToReadCount, currentlyReadingCount: $currentlyReadingCount, alreadyReadCount: $alreadyReadCount)';
}


}

/// @nodoc
abstract mixin class _$BookModelCopyWith<$Res> implements $BookModelCopyWith<$Res> {
  factory _$BookModelCopyWith(_BookModel value, $Res Function(_BookModel) _then) = __$BookModelCopyWithImpl;
@override @useResult
$Res call({
 String key, String title, String? type, String? subtitle,@JsonKey(name: 'author_key') List<String>? authorKey,@JsonKey(name: 'author_name') List<String>? authorName,@JsonKey(name: 'first_publish_year') int? firstPublishYear,@JsonKey(name: 'edition_count') int? editionCount,@JsonKey(name: 'cover_i') int? coverI,@JsonKey(name: 'cover_edition_key') String? coverEditionKey, List<String>? isbn, List<String>? language,@JsonKey(name: 'number_of_pages_median') int? numberOfPagesMedian, List<String>? subject,@JsonKey(name: 'ratings_average') double? ratingsAverage,@JsonKey(name: 'ratings_count') int? ratingsCount,@JsonKey(name: 'want_to_read_count') int? wantToReadCount,@JsonKey(name: 'currently_reading_count') int? currentlyReadingCount,@JsonKey(name: 'already_read_count') int? alreadyReadCount
});




}
/// @nodoc
class __$BookModelCopyWithImpl<$Res>
    implements _$BookModelCopyWith<$Res> {
  __$BookModelCopyWithImpl(this._self, this._then);

  final _BookModel _self;
  final $Res Function(_BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? title = null,Object? type = freezed,Object? subtitle = freezed,Object? authorKey = freezed,Object? authorName = freezed,Object? firstPublishYear = freezed,Object? editionCount = freezed,Object? coverI = freezed,Object? coverEditionKey = freezed,Object? isbn = freezed,Object? language = freezed,Object? numberOfPagesMedian = freezed,Object? subject = freezed,Object? ratingsAverage = freezed,Object? ratingsCount = freezed,Object? wantToReadCount = freezed,Object? currentlyReadingCount = freezed,Object? alreadyReadCount = freezed,}) {
  return _then(_BookModel(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authorKey: freezed == authorKey ? _self._authorKey : authorKey // ignore: cast_nullable_to_non_nullable
as List<String>?,authorName: freezed == authorName ? _self._authorName : authorName // ignore: cast_nullable_to_non_nullable
as List<String>?,firstPublishYear: freezed == firstPublishYear ? _self.firstPublishYear : firstPublishYear // ignore: cast_nullable_to_non_nullable
as int?,editionCount: freezed == editionCount ? _self.editionCount : editionCount // ignore: cast_nullable_to_non_nullable
as int?,coverI: freezed == coverI ? _self.coverI : coverI // ignore: cast_nullable_to_non_nullable
as int?,coverEditionKey: freezed == coverEditionKey ? _self.coverEditionKey : coverEditionKey // ignore: cast_nullable_to_non_nullable
as String?,isbn: freezed == isbn ? _self._isbn : isbn // ignore: cast_nullable_to_non_nullable
as List<String>?,language: freezed == language ? _self._language : language // ignore: cast_nullable_to_non_nullable
as List<String>?,numberOfPagesMedian: freezed == numberOfPagesMedian ? _self.numberOfPagesMedian : numberOfPagesMedian // ignore: cast_nullable_to_non_nullable
as int?,subject: freezed == subject ? _self._subject : subject // ignore: cast_nullable_to_non_nullable
as List<String>?,ratingsAverage: freezed == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double?,ratingsCount: freezed == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int?,wantToReadCount: freezed == wantToReadCount ? _self.wantToReadCount : wantToReadCount // ignore: cast_nullable_to_non_nullable
as int?,currentlyReadingCount: freezed == currentlyReadingCount ? _self.currentlyReadingCount : currentlyReadingCount // ignore: cast_nullable_to_non_nullable
as int?,alreadyReadCount: freezed == alreadyReadCount ? _self.alreadyReadCount : alreadyReadCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
