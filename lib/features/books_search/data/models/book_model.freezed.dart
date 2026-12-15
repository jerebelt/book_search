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

 String get id; VolumeInfoModel get volumeInfo;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.volumeInfo, _this.volumeInfo) || other.volumeInfo == _this.volumeInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookModel;
  return Object.hash(runtimeType,_this.id,_this.volumeInfo);
}

@override
String toString() {
  final _this = this as BookModel;
  return 'BookModel(id: ${_this.id}, volumeInfo: ${_this.volumeInfo})';
}


}

/// @nodoc
abstract mixin class $BookModelCopyWith<$Res>  {
  factory $BookModelCopyWith(BookModel value, $Res Function(BookModel) _then) = _$BookModelCopyWithImpl;
@useResult
$Res call({
 String id, VolumeInfoModel volumeInfo
});


$VolumeInfoModelCopyWith<$Res> get volumeInfo;

}
/// @nodoc
class _$BookModelCopyWithImpl<$Res>
    implements $BookModelCopyWith<$Res> {
  _$BookModelCopyWithImpl(this._self, this._then);

  final BookModel _self;
  final $Res Function(BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? volumeInfo = null,}) {
  return _then(BookModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,volumeInfo: null == volumeInfo ? _self.volumeInfo : volumeInfo // ignore: cast_nullable_to_non_nullable
as VolumeInfoModel,
  ));
}
/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeInfoModelCopyWith<$Res> get volumeInfo {
  
  return $VolumeInfoModelCopyWith<$Res>(_self.volumeInfo, (value) {
    return _then(_self.copyWith(volumeInfo: value));
  });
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  VolumeInfoModel volumeInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.volumeInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  VolumeInfoModel volumeInfo)  $default,) {final _that = this;
switch (_that) {
case _BookModel():
return $default(_that.id,_that.volumeInfo);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  VolumeInfoModel volumeInfo)?  $default,) {final _that = this;
switch (_that) {
case _BookModel() when $default != null:
return $default(_that.id,_that.volumeInfo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookModel extends BookModel {
  const _BookModel({required this.id, required this.volumeInfo}): super._();
  factory _BookModel.fromJson(Map<String, dynamic> json) => _$BookModelFromJson(json);

@override final  String id;
@override final  VolumeInfoModel volumeInfo;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookModel&&(identical(other.id, id) || other.id == id)&&(identical(other.volumeInfo, volumeInfo) || other.volumeInfo == volumeInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,volumeInfo);
}

@override
String toString() {
    return 'BookModel(id: $id, volumeInfo: $volumeInfo)';
}


}

/// @nodoc
abstract mixin class _$BookModelCopyWith<$Res> implements $BookModelCopyWith<$Res> {
  factory _$BookModelCopyWith(_BookModel value, $Res Function(_BookModel) _then) = __$BookModelCopyWithImpl;
@override @useResult
$Res call({
 String id, VolumeInfoModel volumeInfo
});


@override $VolumeInfoModelCopyWith<$Res> get volumeInfo;

}
/// @nodoc
class __$BookModelCopyWithImpl<$Res>
    implements _$BookModelCopyWith<$Res> {
  __$BookModelCopyWithImpl(this._self, this._then);

  final _BookModel _self;
  final $Res Function(_BookModel) _then;

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? volumeInfo = null,}) {
  return _then(_BookModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,volumeInfo: null == volumeInfo ? _self.volumeInfo : volumeInfo // ignore: cast_nullable_to_non_nullable
as VolumeInfoModel,
  ));
}

/// Create a copy of BookModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeInfoModelCopyWith<$Res> get volumeInfo {
  
  return $VolumeInfoModelCopyWith<$Res>(_self.volumeInfo, (value) {
    return _then(_self.copyWith(volumeInfo: value));
  });
}
}


/// @nodoc
mixin _$VolumeInfoModel {

 String get title; String? get subtitle; List<String>? get authors; String? get publisher; String? get publishedDate; String? get description; int? get pageCount; List<String>? get categories; double? get averageRating; int? get ratingsCount; ImageLinksModel? get imageLinks;
/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeInfoModelCopyWith<VolumeInfoModel> get copyWith => _$VolumeInfoModelCopyWithImpl<VolumeInfoModel>(this as VolumeInfoModel, _$identity);

  /// Serializes this VolumeInfoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VolumeInfoModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeInfoModel&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&const DeepCollectionEquality().equals(other.authors, _this.authors)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.publishedDate, _this.publishedDate) || other.publishedDate == _this.publishedDate)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.pageCount, _this.pageCount) || other.pageCount == _this.pageCount)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.averageRating, _this.averageRating) || other.averageRating == _this.averageRating)&&(identical(other.ratingsCount, _this.ratingsCount) || other.ratingsCount == _this.ratingsCount)&&(identical(other.imageLinks, _this.imageLinks) || other.imageLinks == _this.imageLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VolumeInfoModel;
  return Object.hash(runtimeType,_this.title,_this.subtitle,const DeepCollectionEquality().hash(_this.authors),_this.publisher,_this.publishedDate,_this.description,_this.pageCount,const DeepCollectionEquality().hash(_this.categories),_this.averageRating,_this.ratingsCount,_this.imageLinks);
}

@override
String toString() {
  final _this = this as VolumeInfoModel;
  return 'VolumeInfoModel(title: ${_this.title}, subtitle: ${_this.subtitle}, authors: ${_this.authors}, publisher: ${_this.publisher}, publishedDate: ${_this.publishedDate}, description: ${_this.description}, pageCount: ${_this.pageCount}, categories: ${_this.categories}, averageRating: ${_this.averageRating}, ratingsCount: ${_this.ratingsCount}, imageLinks: ${_this.imageLinks})';
}


}

/// @nodoc
abstract mixin class $VolumeInfoModelCopyWith<$Res>  {
  factory $VolumeInfoModelCopyWith(VolumeInfoModel value, $Res Function(VolumeInfoModel) _then) = _$VolumeInfoModelCopyWithImpl;
@useResult
$Res call({
 String title, String? subtitle, List<String>? authors, String? publisher, String? publishedDate, String? description, int? pageCount, List<String>? categories, double? averageRating, int? ratingsCount, ImageLinksModel? imageLinks
});


$ImageLinksModelCopyWith<$Res>? get imageLinks;

}
/// @nodoc
class _$VolumeInfoModelCopyWithImpl<$Res>
    implements $VolumeInfoModelCopyWith<$Res> {
  _$VolumeInfoModelCopyWithImpl(this._self, this._then);

  final VolumeInfoModel _self;
  final $Res Function(VolumeInfoModel) _then;

/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = freezed,Object? authors = freezed,Object? publisher = freezed,Object? publishedDate = freezed,Object? description = freezed,Object? pageCount = freezed,Object? categories = freezed,Object? averageRating = freezed,Object? ratingsCount = freezed,Object? imageLinks = freezed,}) {
  return _then(VolumeInfoModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authors: freezed == authors ? _self.authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,categories: freezed == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,ratingsCount: freezed == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int?,imageLinks: freezed == imageLinks ? _self.imageLinks : imageLinks // ignore: cast_nullable_to_non_nullable
as ImageLinksModel?,
  ));
}
/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageLinksModelCopyWith<$Res>? get imageLinks {
    if (_self.imageLinks == null) {
    return null;
  }

  return $ImageLinksModelCopyWith<$Res>(_self.imageLinks!, (value) {
    return _then(_self.copyWith(imageLinks: value));
  });
}
}


/// Adds pattern-matching-related methods to [VolumeInfoModel].
extension VolumeInfoModelPatterns on VolumeInfoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VolumeInfoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VolumeInfoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VolumeInfoModel value)  $default,){
final _that = this;
switch (_that) {
case _VolumeInfoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VolumeInfoModel value)?  $default,){
final _that = this;
switch (_that) {
case _VolumeInfoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String? subtitle,  List<String>? authors,  String? publisher,  String? publishedDate,  String? description,  int? pageCount,  List<String>? categories,  double? averageRating,  int? ratingsCount,  ImageLinksModel? imageLinks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VolumeInfoModel() when $default != null:
return $default(_that.title,_that.subtitle,_that.authors,_that.publisher,_that.publishedDate,_that.description,_that.pageCount,_that.categories,_that.averageRating,_that.ratingsCount,_that.imageLinks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String? subtitle,  List<String>? authors,  String? publisher,  String? publishedDate,  String? description,  int? pageCount,  List<String>? categories,  double? averageRating,  int? ratingsCount,  ImageLinksModel? imageLinks)  $default,) {final _that = this;
switch (_that) {
case _VolumeInfoModel():
return $default(_that.title,_that.subtitle,_that.authors,_that.publisher,_that.publishedDate,_that.description,_that.pageCount,_that.categories,_that.averageRating,_that.ratingsCount,_that.imageLinks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String? subtitle,  List<String>? authors,  String? publisher,  String? publishedDate,  String? description,  int? pageCount,  List<String>? categories,  double? averageRating,  int? ratingsCount,  ImageLinksModel? imageLinks)?  $default,) {final _that = this;
switch (_that) {
case _VolumeInfoModel() when $default != null:
return $default(_that.title,_that.subtitle,_that.authors,_that.publisher,_that.publishedDate,_that.description,_that.pageCount,_that.categories,_that.averageRating,_that.ratingsCount,_that.imageLinks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VolumeInfoModel implements VolumeInfoModel {
  const _VolumeInfoModel({required this.title, this.subtitle,  List<String>? authors, this.publisher, this.publishedDate, this.description, this.pageCount,  List<String>? categories, this.averageRating, this.ratingsCount, this.imageLinks}): _authors = authors,_categories = categories;
  factory _VolumeInfoModel.fromJson(Map<String, dynamic> json) => _$VolumeInfoModelFromJson(json);

@override final  String title;
@override final  String? subtitle;
 final  List<String>? _authors;
@override List<String>? get authors {
  final value = _authors;
  if (value == null) return null;
  if (_authors is EqualUnmodifiableListView) return _authors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? publisher;
@override final  String? publishedDate;
@override final  String? description;
@override final  int? pageCount;
 final  List<String>? _categories;
@override List<String>? get categories {
  final value = _categories;
  if (value == null) return null;
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  double? averageRating;
@override final  int? ratingsCount;
@override final  ImageLinksModel? imageLinks;

/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VolumeInfoModelCopyWith<_VolumeInfoModel> get copyWith => __$VolumeInfoModelCopyWithImpl<_VolumeInfoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VolumeInfoModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VolumeInfoModel&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&const DeepCollectionEquality().equals(other.authors, _authors)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.publishedDate, publishedDate) || other.publishedDate == publishedDate)&&(identical(other.description, description) || other.description == description)&&(identical(other.pageCount, pageCount) || other.pageCount == pageCount)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.averageRating, averageRating) || other.averageRating == averageRating)&&(identical(other.ratingsCount, ratingsCount) || other.ratingsCount == ratingsCount)&&(identical(other.imageLinks, imageLinks) || other.imageLinks == imageLinks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,subtitle,const DeepCollectionEquality().hash(_authors),publisher,publishedDate,description,pageCount,const DeepCollectionEquality().hash(_categories),averageRating,ratingsCount,imageLinks);
}

@override
String toString() {
    return 'VolumeInfoModel(title: $title, subtitle: $subtitle, authors: $authors, publisher: $publisher, publishedDate: $publishedDate, description: $description, pageCount: $pageCount, categories: $categories, averageRating: $averageRating, ratingsCount: $ratingsCount, imageLinks: $imageLinks)';
}


}

/// @nodoc
abstract mixin class _$VolumeInfoModelCopyWith<$Res> implements $VolumeInfoModelCopyWith<$Res> {
  factory _$VolumeInfoModelCopyWith(_VolumeInfoModel value, $Res Function(_VolumeInfoModel) _then) = __$VolumeInfoModelCopyWithImpl;
@override @useResult
$Res call({
 String title, String? subtitle, List<String>? authors, String? publisher, String? publishedDate, String? description, int? pageCount, List<String>? categories, double? averageRating, int? ratingsCount, ImageLinksModel? imageLinks
});


@override $ImageLinksModelCopyWith<$Res>? get imageLinks;

}
/// @nodoc
class __$VolumeInfoModelCopyWithImpl<$Res>
    implements _$VolumeInfoModelCopyWith<$Res> {
  __$VolumeInfoModelCopyWithImpl(this._self, this._then);

  final _VolumeInfoModel _self;
  final $Res Function(_VolumeInfoModel) _then;

/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? subtitle = freezed,Object? authors = freezed,Object? publisher = freezed,Object? publishedDate = freezed,Object? description = freezed,Object? pageCount = freezed,Object? categories = freezed,Object? averageRating = freezed,Object? ratingsCount = freezed,Object? imageLinks = freezed,}) {
  return _then(_VolumeInfoModel(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,authors: freezed == authors ? _self._authors : authors // ignore: cast_nullable_to_non_nullable
as List<String>?,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,pageCount: freezed == pageCount ? _self.pageCount : pageCount // ignore: cast_nullable_to_non_nullable
as int?,categories: freezed == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<String>?,averageRating: freezed == averageRating ? _self.averageRating : averageRating // ignore: cast_nullable_to_non_nullable
as double?,ratingsCount: freezed == ratingsCount ? _self.ratingsCount : ratingsCount // ignore: cast_nullable_to_non_nullable
as int?,imageLinks: freezed == imageLinks ? _self.imageLinks : imageLinks // ignore: cast_nullable_to_non_nullable
as ImageLinksModel?,
  ));
}

/// Create a copy of VolumeInfoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageLinksModelCopyWith<$Res>? get imageLinks {
    if (_self.imageLinks == null) {
    return null;
  }

  return $ImageLinksModelCopyWith<$Res>(_self.imageLinks!, (value) {
    return _then(_self.copyWith(imageLinks: value));
  });
}
}


/// @nodoc
mixin _$ImageLinksModel {

 String? get smallThumbnail; String? get thumbnail;
/// Create a copy of ImageLinksModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageLinksModelCopyWith<ImageLinksModel> get copyWith => _$ImageLinksModelCopyWithImpl<ImageLinksModel>(this as ImageLinksModel, _$identity);

  /// Serializes this ImageLinksModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageLinksModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageLinksModel&&(identical(other.smallThumbnail, _this.smallThumbnail) || other.smallThumbnail == _this.smallThumbnail)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageLinksModel;
  return Object.hash(runtimeType,_this.smallThumbnail,_this.thumbnail);
}

@override
String toString() {
  final _this = this as ImageLinksModel;
  return 'ImageLinksModel(smallThumbnail: ${_this.smallThumbnail}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $ImageLinksModelCopyWith<$Res>  {
  factory $ImageLinksModelCopyWith(ImageLinksModel value, $Res Function(ImageLinksModel) _then) = _$ImageLinksModelCopyWithImpl;
@useResult
$Res call({
 String? smallThumbnail, String? thumbnail
});




}
/// @nodoc
class _$ImageLinksModelCopyWithImpl<$Res>
    implements $ImageLinksModelCopyWith<$Res> {
  _$ImageLinksModelCopyWithImpl(this._self, this._then);

  final ImageLinksModel _self;
  final $Res Function(ImageLinksModel) _then;

/// Create a copy of ImageLinksModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? smallThumbnail = freezed,Object? thumbnail = freezed,}) {
  return _then(ImageLinksModel(
smallThumbnail: freezed == smallThumbnail ? _self.smallThumbnail : smallThumbnail // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageLinksModel].
extension ImageLinksModelPatterns on ImageLinksModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageLinksModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageLinksModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageLinksModel value)  $default,){
final _that = this;
switch (_that) {
case _ImageLinksModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageLinksModel value)?  $default,){
final _that = this;
switch (_that) {
case _ImageLinksModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? smallThumbnail,  String? thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageLinksModel() when $default != null:
return $default(_that.smallThumbnail,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? smallThumbnail,  String? thumbnail)  $default,) {final _that = this;
switch (_that) {
case _ImageLinksModel():
return $default(_that.smallThumbnail,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? smallThumbnail,  String? thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _ImageLinksModel() when $default != null:
return $default(_that.smallThumbnail,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageLinksModel implements ImageLinksModel {
  const _ImageLinksModel({this.smallThumbnail, this.thumbnail});
  factory _ImageLinksModel.fromJson(Map<String, dynamic> json) => _$ImageLinksModelFromJson(json);

@override final  String? smallThumbnail;
@override final  String? thumbnail;

/// Create a copy of ImageLinksModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageLinksModelCopyWith<_ImageLinksModel> get copyWith => __$ImageLinksModelCopyWithImpl<_ImageLinksModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageLinksModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageLinksModel&&(identical(other.smallThumbnail, smallThumbnail) || other.smallThumbnail == smallThumbnail)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,smallThumbnail,thumbnail);
}

@override
String toString() {
    return 'ImageLinksModel(smallThumbnail: $smallThumbnail, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$ImageLinksModelCopyWith<$Res> implements $ImageLinksModelCopyWith<$Res> {
  factory _$ImageLinksModelCopyWith(_ImageLinksModel value, $Res Function(_ImageLinksModel) _then) = __$ImageLinksModelCopyWithImpl;
@override @useResult
$Res call({
 String? smallThumbnail, String? thumbnail
});




}
/// @nodoc
class __$ImageLinksModelCopyWithImpl<$Res>
    implements _$ImageLinksModelCopyWith<$Res> {
  __$ImageLinksModelCopyWithImpl(this._self, this._then);

  final _ImageLinksModel _self;
  final $Res Function(_ImageLinksModel) _then;

/// Create a copy of ImageLinksModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? smallThumbnail = freezed,Object? thumbnail = freezed,}) {
  return _then(_ImageLinksModel(
smallThumbnail: freezed == smallThumbnail ? _self.smallThumbnail : smallThumbnail // ignore: cast_nullable_to_non_nullable
as String?,thumbnail: freezed == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
