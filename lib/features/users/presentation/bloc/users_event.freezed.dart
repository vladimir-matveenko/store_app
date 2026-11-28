// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UsersEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UsersEvent()';
}


}

/// @nodoc
class $UsersEventCopyWith<$Res>  {
$UsersEventCopyWith(UsersEvent _, $Res Function(UsersEvent) __);
}


/// Adds pattern-matching-related methods to [UsersEvent].
extension UsersEventPatterns on UsersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( UsersFetched value)?  usersFetched,TResult Function( NextUsersFetched value)?  nextUsersFetched,TResult Function( UsersSortingChanged value)?  usersSortingChanged,TResult Function( UsersSearchStarted value)?  usersSearchStarted,TResult Function( UserFetched value)?  userFetched,required TResult orElse(),}){
final _that = this;
switch (_that) {
case UsersFetched() when usersFetched != null:
return usersFetched(_that);case NextUsersFetched() when nextUsersFetched != null:
return nextUsersFetched(_that);case UsersSortingChanged() when usersSortingChanged != null:
return usersSortingChanged(_that);case UsersSearchStarted() when usersSearchStarted != null:
return usersSearchStarted(_that);case UserFetched() when userFetched != null:
return userFetched(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( UsersFetched value)  usersFetched,required TResult Function( NextUsersFetched value)  nextUsersFetched,required TResult Function( UsersSortingChanged value)  usersSortingChanged,required TResult Function( UsersSearchStarted value)  usersSearchStarted,required TResult Function( UserFetched value)  userFetched,}){
final _that = this;
switch (_that) {
case UsersFetched():
return usersFetched(_that);case NextUsersFetched():
return nextUsersFetched(_that);case UsersSortingChanged():
return usersSortingChanged(_that);case UsersSearchStarted():
return usersSearchStarted(_that);case UserFetched():
return userFetched(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( UsersFetched value)?  usersFetched,TResult? Function( NextUsersFetched value)?  nextUsersFetched,TResult? Function( UsersSortingChanged value)?  usersSortingChanged,TResult? Function( UsersSearchStarted value)?  usersSearchStarted,TResult? Function( UserFetched value)?  userFetched,}){
final _that = this;
switch (_that) {
case UsersFetched() when usersFetched != null:
return usersFetched(_that);case NextUsersFetched() when nextUsersFetched != null:
return nextUsersFetched(_that);case UsersSortingChanged() when usersSortingChanged != null:
return usersSortingChanged(_that);case UsersSearchStarted() when usersSearchStarted != null:
return usersSearchStarted(_that);case UserFetched() when userFetched != null:
return userFetched(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( bool? loadSilent)?  usersFetched,TResult Function()?  nextUsersFetched,TResult Function( Sorting? sorting)?  usersSortingChanged,TResult Function( String? search)?  usersSearchStarted,TResult Function( String id)?  userFetched,required TResult orElse(),}) {final _that = this;
switch (_that) {
case UsersFetched() when usersFetched != null:
return usersFetched(_that.loadSilent);case NextUsersFetched() when nextUsersFetched != null:
return nextUsersFetched();case UsersSortingChanged() when usersSortingChanged != null:
return usersSortingChanged(_that.sorting);case UsersSearchStarted() when usersSearchStarted != null:
return usersSearchStarted(_that.search);case UserFetched() when userFetched != null:
return userFetched(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( bool? loadSilent)  usersFetched,required TResult Function()  nextUsersFetched,required TResult Function( Sorting? sorting)  usersSortingChanged,required TResult Function( String? search)  usersSearchStarted,required TResult Function( String id)  userFetched,}) {final _that = this;
switch (_that) {
case UsersFetched():
return usersFetched(_that.loadSilent);case NextUsersFetched():
return nextUsersFetched();case UsersSortingChanged():
return usersSortingChanged(_that.sorting);case UsersSearchStarted():
return usersSearchStarted(_that.search);case UserFetched():
return userFetched(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( bool? loadSilent)?  usersFetched,TResult? Function()?  nextUsersFetched,TResult? Function( Sorting? sorting)?  usersSortingChanged,TResult? Function( String? search)?  usersSearchStarted,TResult? Function( String id)?  userFetched,}) {final _that = this;
switch (_that) {
case UsersFetched() when usersFetched != null:
return usersFetched(_that.loadSilent);case NextUsersFetched() when nextUsersFetched != null:
return nextUsersFetched();case UsersSortingChanged() when usersSortingChanged != null:
return usersSortingChanged(_that.sorting);case UsersSearchStarted() when usersSearchStarted != null:
return usersSearchStarted(_that.search);case UserFetched() when userFetched != null:
return userFetched(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class UsersFetched implements UsersEvent {
  const UsersFetched({this.loadSilent});
  

 final  bool? loadSilent;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersFetchedCopyWith<UsersFetched> get copyWith => _$UsersFetchedCopyWithImpl<UsersFetched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersFetched&&(identical(other.loadSilent, loadSilent) || other.loadSilent == loadSilent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loadSilent);
}

@override
String toString() {
    return 'UsersEvent.usersFetched(loadSilent: $loadSilent)';
}


}

/// @nodoc
abstract mixin class $UsersFetchedCopyWith<$Res> implements $UsersEventCopyWith<$Res> {
  factory $UsersFetchedCopyWith(UsersFetched value, $Res Function(UsersFetched) _then) = _$UsersFetchedCopyWithImpl;
@useResult
$Res call({
 bool? loadSilent
});




}
/// @nodoc
class _$UsersFetchedCopyWithImpl<$Res>
    implements $UsersFetchedCopyWith<$Res> {
  _$UsersFetchedCopyWithImpl(this._self, this._then);

  final UsersFetched _self;
  final $Res Function(UsersFetched) _then;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? loadSilent = freezed,}) {
  return _then(UsersFetched(
loadSilent: freezed == loadSilent ? _self.loadSilent : loadSilent // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class NextUsersFetched implements UsersEvent {
  const NextUsersFetched();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NextUsersFetched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'UsersEvent.nextUsersFetched()';
}


}

/// @nodoc
class $NextUsersFetchedCopyWith<$Res> implements $UsersEventCopyWith<$Res> {
$NextUsersFetchedCopyWith(NextUsersFetched _, $Res Function(NextUsersFetched) __);
}
/// @nodoc
class _$NextUsersFetchedCopyWithImpl<$Res>
    implements $NextUsersFetchedCopyWith<$Res> {
  _$NextUsersFetchedCopyWithImpl(this._self, this._then);

  final NextUsersFetched _self;
  final $Res Function(NextUsersFetched) _then;




}

/// @nodoc


class UsersSortingChanged implements UsersEvent {
  const UsersSortingChanged({this.sorting});
  

 final  Sorting? sorting;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersSortingChangedCopyWith<UsersSortingChanged> get copyWith => _$UsersSortingChangedCopyWithImpl<UsersSortingChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersSortingChanged&&(identical(other.sorting, sorting) || other.sorting == sorting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sorting);
}

@override
String toString() {
    return 'UsersEvent.usersSortingChanged(sorting: $sorting)';
}


}

/// @nodoc
abstract mixin class $UsersSortingChangedCopyWith<$Res> implements $UsersEventCopyWith<$Res> {
  factory $UsersSortingChangedCopyWith(UsersSortingChanged value, $Res Function(UsersSortingChanged) _then) = _$UsersSortingChangedCopyWithImpl;
@useResult
$Res call({
 Sorting? sorting
});




}
/// @nodoc
class _$UsersSortingChangedCopyWithImpl<$Res>
    implements $UsersSortingChangedCopyWith<$Res> {
  _$UsersSortingChangedCopyWithImpl(this._self, this._then);

  final UsersSortingChanged _self;
  final $Res Function(UsersSortingChanged) _then;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sorting = freezed,}) {
  return _then(UsersSortingChanged(
sorting: freezed == sorting ? _self.sorting : sorting // ignore: cast_nullable_to_non_nullable
as Sorting?,
  ));
}


}

/// @nodoc


class UsersSearchStarted implements UsersEvent {
  const UsersSearchStarted({this.search});
  

 final  String? search;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersSearchStartedCopyWith<UsersSearchStarted> get copyWith => _$UsersSearchStartedCopyWithImpl<UsersSearchStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersSearchStarted&&(identical(other.search, search) || other.search == search));
}


@override
int get hashCode {
    return Object.hash(runtimeType,search);
}

@override
String toString() {
    return 'UsersEvent.usersSearchStarted(search: $search)';
}


}

/// @nodoc
abstract mixin class $UsersSearchStartedCopyWith<$Res> implements $UsersEventCopyWith<$Res> {
  factory $UsersSearchStartedCopyWith(UsersSearchStarted value, $Res Function(UsersSearchStarted) _then) = _$UsersSearchStartedCopyWithImpl;
@useResult
$Res call({
 String? search
});




}
/// @nodoc
class _$UsersSearchStartedCopyWithImpl<$Res>
    implements $UsersSearchStartedCopyWith<$Res> {
  _$UsersSearchStartedCopyWithImpl(this._self, this._then);

  final UsersSearchStarted _self;
  final $Res Function(UsersSearchStarted) _then;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? search = freezed,}) {
  return _then(UsersSearchStarted(
search: freezed == search ? _self.search : search // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class UserFetched implements UsersEvent {
  const UserFetched(this.id);
  

 final  String id;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserFetchedCopyWith<UserFetched> get copyWith => _$UserFetchedCopyWithImpl<UserFetched>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UserFetched&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'UsersEvent.userFetched(id: $id)';
}


}

/// @nodoc
abstract mixin class $UserFetchedCopyWith<$Res> implements $UsersEventCopyWith<$Res> {
  factory $UserFetchedCopyWith(UserFetched value, $Res Function(UserFetched) _then) = _$UserFetchedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$UserFetchedCopyWithImpl<$Res>
    implements $UserFetchedCopyWith<$Res> {
  _$UserFetchedCopyWithImpl(this._self, this._then);

  final UserFetched _self;
  final $Res Function(UserFetched) _then;

/// Create a copy of UsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(UserFetched(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
