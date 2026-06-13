// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'home_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HomeState {

// حالة تاب "كل المستخدمين" وبياناته
 RequestStatus get allUsersStatus; HomeModel? get allUsers; String? get allUsersErrorMessage;// حالة تاب "المستخدمين القريبين" وبياناته
 RequestStatus get nearbyStatus; HomeModel? get nearbyUsers; String? get nearbyErrorMessage;// // حالة تاب "المطابقات" وبياناته
 RequestStatus get matchedStatus; HomeModel? get matchedUsers; String? get matchedErrorMessage; RequestStatus get locationStatus;// متغيرات عامة (اختياري)
 bool get isNoInternet;
/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HomeStateCopyWith<HomeState> get copyWith => _$HomeStateCopyWithImpl<HomeState>(this as HomeState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HomeState&&(identical(other.allUsersStatus, allUsersStatus) || other.allUsersStatus == allUsersStatus)&&(identical(other.allUsers, allUsers) || other.allUsers == allUsers)&&(identical(other.allUsersErrorMessage, allUsersErrorMessage) || other.allUsersErrorMessage == allUsersErrorMessage)&&(identical(other.nearbyStatus, nearbyStatus) || other.nearbyStatus == nearbyStatus)&&(identical(other.nearbyUsers, nearbyUsers) || other.nearbyUsers == nearbyUsers)&&(identical(other.nearbyErrorMessage, nearbyErrorMessage) || other.nearbyErrorMessage == nearbyErrorMessage)&&(identical(other.matchedStatus, matchedStatus) || other.matchedStatus == matchedStatus)&&(identical(other.matchedUsers, matchedUsers) || other.matchedUsers == matchedUsers)&&(identical(other.matchedErrorMessage, matchedErrorMessage) || other.matchedErrorMessage == matchedErrorMessage)&&(identical(other.locationStatus, locationStatus) || other.locationStatus == locationStatus)&&(identical(other.isNoInternet, isNoInternet) || other.isNoInternet == isNoInternet));
}


@override
int get hashCode => Object.hash(runtimeType,allUsersStatus,allUsers,allUsersErrorMessage,nearbyStatus,nearbyUsers,nearbyErrorMessage,matchedStatus,matchedUsers,matchedErrorMessage,locationStatus,isNoInternet);

@override
String toString() {
  return 'HomeState(allUsersStatus: $allUsersStatus, allUsers: $allUsers, allUsersErrorMessage: $allUsersErrorMessage, nearbyStatus: $nearbyStatus, nearbyUsers: $nearbyUsers, nearbyErrorMessage: $nearbyErrorMessage, matchedStatus: $matchedStatus, matchedUsers: $matchedUsers, matchedErrorMessage: $matchedErrorMessage, locationStatus: $locationStatus, isNoInternet: $isNoInternet)';
}


}

/// @nodoc
abstract mixin class $HomeStateCopyWith<$Res>  {
  factory $HomeStateCopyWith(HomeState value, $Res Function(HomeState) _then) = _$HomeStateCopyWithImpl;
@useResult
$Res call({
 RequestStatus allUsersStatus, HomeModel? allUsers, String? allUsersErrorMessage, RequestStatus nearbyStatus, HomeModel? nearbyUsers, String? nearbyErrorMessage, RequestStatus matchedStatus, HomeModel? matchedUsers, String? matchedErrorMessage, RequestStatus locationStatus, bool isNoInternet
});




}
/// @nodoc
class _$HomeStateCopyWithImpl<$Res>
    implements $HomeStateCopyWith<$Res> {
  _$HomeStateCopyWithImpl(this._self, this._then);

  final HomeState _self;
  final $Res Function(HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allUsersStatus = null,Object? allUsers = freezed,Object? allUsersErrorMessage = freezed,Object? nearbyStatus = null,Object? nearbyUsers = freezed,Object? nearbyErrorMessage = freezed,Object? matchedStatus = null,Object? matchedUsers = freezed,Object? matchedErrorMessage = freezed,Object? locationStatus = null,Object? isNoInternet = null,}) {
  return _then(_self.copyWith(
allUsersStatus: null == allUsersStatus ? _self.allUsersStatus : allUsersStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,allUsers: freezed == allUsers ? _self.allUsers : allUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,allUsersErrorMessage: freezed == allUsersErrorMessage ? _self.allUsersErrorMessage : allUsersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,nearbyStatus: null == nearbyStatus ? _self.nearbyStatus : nearbyStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,nearbyUsers: freezed == nearbyUsers ? _self.nearbyUsers : nearbyUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,nearbyErrorMessage: freezed == nearbyErrorMessage ? _self.nearbyErrorMessage : nearbyErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,matchedStatus: null == matchedStatus ? _self.matchedStatus : matchedStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,matchedUsers: freezed == matchedUsers ? _self.matchedUsers : matchedUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,matchedErrorMessage: freezed == matchedErrorMessage ? _self.matchedErrorMessage : matchedErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,locationStatus: null == locationStatus ? _self.locationStatus : locationStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,isNoInternet: null == isNoInternet ? _self.isNoInternet : isNoInternet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [HomeState].
extension HomeStatePatterns on HomeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HomeState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HomeState value)  $default,){
final _that = this;
switch (_that) {
case _HomeState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HomeState value)?  $default,){
final _that = this;
switch (_that) {
case _HomeState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RequestStatus allUsersStatus,  HomeModel? allUsers,  String? allUsersErrorMessage,  RequestStatus nearbyStatus,  HomeModel? nearbyUsers,  String? nearbyErrorMessage,  RequestStatus matchedStatus,  HomeModel? matchedUsers,  String? matchedErrorMessage,  RequestStatus locationStatus,  bool isNoInternet)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.allUsersStatus,_that.allUsers,_that.allUsersErrorMessage,_that.nearbyStatus,_that.nearbyUsers,_that.nearbyErrorMessage,_that.matchedStatus,_that.matchedUsers,_that.matchedErrorMessage,_that.locationStatus,_that.isNoInternet);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RequestStatus allUsersStatus,  HomeModel? allUsers,  String? allUsersErrorMessage,  RequestStatus nearbyStatus,  HomeModel? nearbyUsers,  String? nearbyErrorMessage,  RequestStatus matchedStatus,  HomeModel? matchedUsers,  String? matchedErrorMessage,  RequestStatus locationStatus,  bool isNoInternet)  $default,) {final _that = this;
switch (_that) {
case _HomeState():
return $default(_that.allUsersStatus,_that.allUsers,_that.allUsersErrorMessage,_that.nearbyStatus,_that.nearbyUsers,_that.nearbyErrorMessage,_that.matchedStatus,_that.matchedUsers,_that.matchedErrorMessage,_that.locationStatus,_that.isNoInternet);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RequestStatus allUsersStatus,  HomeModel? allUsers,  String? allUsersErrorMessage,  RequestStatus nearbyStatus,  HomeModel? nearbyUsers,  String? nearbyErrorMessage,  RequestStatus matchedStatus,  HomeModel? matchedUsers,  String? matchedErrorMessage,  RequestStatus locationStatus,  bool isNoInternet)?  $default,) {final _that = this;
switch (_that) {
case _HomeState() when $default != null:
return $default(_that.allUsersStatus,_that.allUsers,_that.allUsersErrorMessage,_that.nearbyStatus,_that.nearbyUsers,_that.nearbyErrorMessage,_that.matchedStatus,_that.matchedUsers,_that.matchedErrorMessage,_that.locationStatus,_that.isNoInternet);case _:
  return null;

}
}

}

/// @nodoc


class _HomeState implements HomeState {
  const _HomeState({this.allUsersStatus = RequestStatus.initial, this.allUsers, this.allUsersErrorMessage, this.nearbyStatus = RequestStatus.initial, this.nearbyUsers, this.nearbyErrorMessage, this.matchedStatus = RequestStatus.initial, this.matchedUsers, this.matchedErrorMessage, this.locationStatus = RequestStatus.initial, this.isNoInternet = false});
  

// حالة تاب "كل المستخدمين" وبياناته
@override@JsonKey() final  RequestStatus allUsersStatus;
@override final  HomeModel? allUsers;
@override final  String? allUsersErrorMessage;
// حالة تاب "المستخدمين القريبين" وبياناته
@override@JsonKey() final  RequestStatus nearbyStatus;
@override final  HomeModel? nearbyUsers;
@override final  String? nearbyErrorMessage;
// // حالة تاب "المطابقات" وبياناته
@override@JsonKey() final  RequestStatus matchedStatus;
@override final  HomeModel? matchedUsers;
@override final  String? matchedErrorMessage;
@override@JsonKey() final  RequestStatus locationStatus;
// متغيرات عامة (اختياري)
@override@JsonKey() final  bool isNoInternet;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HomeStateCopyWith<_HomeState> get copyWith => __$HomeStateCopyWithImpl<_HomeState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HomeState&&(identical(other.allUsersStatus, allUsersStatus) || other.allUsersStatus == allUsersStatus)&&(identical(other.allUsers, allUsers) || other.allUsers == allUsers)&&(identical(other.allUsersErrorMessage, allUsersErrorMessage) || other.allUsersErrorMessage == allUsersErrorMessage)&&(identical(other.nearbyStatus, nearbyStatus) || other.nearbyStatus == nearbyStatus)&&(identical(other.nearbyUsers, nearbyUsers) || other.nearbyUsers == nearbyUsers)&&(identical(other.nearbyErrorMessage, nearbyErrorMessage) || other.nearbyErrorMessage == nearbyErrorMessage)&&(identical(other.matchedStatus, matchedStatus) || other.matchedStatus == matchedStatus)&&(identical(other.matchedUsers, matchedUsers) || other.matchedUsers == matchedUsers)&&(identical(other.matchedErrorMessage, matchedErrorMessage) || other.matchedErrorMessage == matchedErrorMessage)&&(identical(other.locationStatus, locationStatus) || other.locationStatus == locationStatus)&&(identical(other.isNoInternet, isNoInternet) || other.isNoInternet == isNoInternet));
}


@override
int get hashCode => Object.hash(runtimeType,allUsersStatus,allUsers,allUsersErrorMessage,nearbyStatus,nearbyUsers,nearbyErrorMessage,matchedStatus,matchedUsers,matchedErrorMessage,locationStatus,isNoInternet);

@override
String toString() {
  return 'HomeState(allUsersStatus: $allUsersStatus, allUsers: $allUsers, allUsersErrorMessage: $allUsersErrorMessage, nearbyStatus: $nearbyStatus, nearbyUsers: $nearbyUsers, nearbyErrorMessage: $nearbyErrorMessage, matchedStatus: $matchedStatus, matchedUsers: $matchedUsers, matchedErrorMessage: $matchedErrorMessage, locationStatus: $locationStatus, isNoInternet: $isNoInternet)';
}


}

/// @nodoc
abstract mixin class _$HomeStateCopyWith<$Res> implements $HomeStateCopyWith<$Res> {
  factory _$HomeStateCopyWith(_HomeState value, $Res Function(_HomeState) _then) = __$HomeStateCopyWithImpl;
@override @useResult
$Res call({
 RequestStatus allUsersStatus, HomeModel? allUsers, String? allUsersErrorMessage, RequestStatus nearbyStatus, HomeModel? nearbyUsers, String? nearbyErrorMessage, RequestStatus matchedStatus, HomeModel? matchedUsers, String? matchedErrorMessage, RequestStatus locationStatus, bool isNoInternet
});




}
/// @nodoc
class __$HomeStateCopyWithImpl<$Res>
    implements _$HomeStateCopyWith<$Res> {
  __$HomeStateCopyWithImpl(this._self, this._then);

  final _HomeState _self;
  final $Res Function(_HomeState) _then;

/// Create a copy of HomeState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allUsersStatus = null,Object? allUsers = freezed,Object? allUsersErrorMessage = freezed,Object? nearbyStatus = null,Object? nearbyUsers = freezed,Object? nearbyErrorMessage = freezed,Object? matchedStatus = null,Object? matchedUsers = freezed,Object? matchedErrorMessage = freezed,Object? locationStatus = null,Object? isNoInternet = null,}) {
  return _then(_HomeState(
allUsersStatus: null == allUsersStatus ? _self.allUsersStatus : allUsersStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,allUsers: freezed == allUsers ? _self.allUsers : allUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,allUsersErrorMessage: freezed == allUsersErrorMessage ? _self.allUsersErrorMessage : allUsersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,nearbyStatus: null == nearbyStatus ? _self.nearbyStatus : nearbyStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,nearbyUsers: freezed == nearbyUsers ? _self.nearbyUsers : nearbyUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,nearbyErrorMessage: freezed == nearbyErrorMessage ? _self.nearbyErrorMessage : nearbyErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,matchedStatus: null == matchedStatus ? _self.matchedStatus : matchedStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,matchedUsers: freezed == matchedUsers ? _self.matchedUsers : matchedUsers // ignore: cast_nullable_to_non_nullable
as HomeModel?,matchedErrorMessage: freezed == matchedErrorMessage ? _self.matchedErrorMessage : matchedErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,locationStatus: null == locationStatus ? _self.locationStatus : locationStatus // ignore: cast_nullable_to_non_nullable
as RequestStatus,isNoInternet: null == isNoInternet ? _self.isNoInternet : isNoInternet // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
