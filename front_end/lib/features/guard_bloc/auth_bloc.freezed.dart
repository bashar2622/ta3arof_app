// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InitApp value)?  initApp,TResult Function( _UpdatePlan value)?  updatePlan,TResult Function( _LogOut value)?  logOut,TResult Function( _UpdateProfileStep value)?  updateProfileStep,TResult Function( _SetAuthenticated value)?  setAuthenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InitApp() when initApp != null:
return initApp(_that);case _UpdatePlan() when updatePlan != null:
return updatePlan(_that);case _LogOut() when logOut != null:
return logOut(_that);case _UpdateProfileStep() when updateProfileStep != null:
return updateProfileStep(_that);case _SetAuthenticated() when setAuthenticated != null:
return setAuthenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InitApp value)  initApp,required TResult Function( _UpdatePlan value)  updatePlan,required TResult Function( _LogOut value)  logOut,required TResult Function( _UpdateProfileStep value)  updateProfileStep,required TResult Function( _SetAuthenticated value)  setAuthenticated,}){
final _that = this;
switch (_that) {
case _InitApp():
return initApp(_that);case _UpdatePlan():
return updatePlan(_that);case _LogOut():
return logOut(_that);case _UpdateProfileStep():
return updateProfileStep(_that);case _SetAuthenticated():
return setAuthenticated(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InitApp value)?  initApp,TResult? Function( _UpdatePlan value)?  updatePlan,TResult? Function( _LogOut value)?  logOut,TResult? Function( _UpdateProfileStep value)?  updateProfileStep,TResult? Function( _SetAuthenticated value)?  setAuthenticated,}){
final _that = this;
switch (_that) {
case _InitApp() when initApp != null:
return initApp(_that);case _UpdatePlan() when updatePlan != null:
return updatePlan(_that);case _LogOut() when logOut != null:
return logOut(_that);case _UpdateProfileStep() when updateProfileStep != null:
return updateProfileStep(_that);case _SetAuthenticated() when setAuthenticated != null:
return setAuthenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initApp,TResult Function( String newPlan)?  updatePlan,TResult Function( AuthLogoutReason reason)?  logOut,TResult Function( int newStep)?  updateProfileStep,TResult Function( String accessToken,  String refreshToken,  int profileStep,  String plan,  String accessExpIso,  String refreshExpIso)?  setAuthenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InitApp() when initApp != null:
return initApp();case _UpdatePlan() when updatePlan != null:
return updatePlan(_that.newPlan);case _LogOut() when logOut != null:
return logOut(_that.reason);case _UpdateProfileStep() when updateProfileStep != null:
return updateProfileStep(_that.newStep);case _SetAuthenticated() when setAuthenticated != null:
return setAuthenticated(_that.accessToken,_that.refreshToken,_that.profileStep,_that.plan,_that.accessExpIso,_that.refreshExpIso);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initApp,required TResult Function( String newPlan)  updatePlan,required TResult Function( AuthLogoutReason reason)  logOut,required TResult Function( int newStep)  updateProfileStep,required TResult Function( String accessToken,  String refreshToken,  int profileStep,  String plan,  String accessExpIso,  String refreshExpIso)  setAuthenticated,}) {final _that = this;
switch (_that) {
case _InitApp():
return initApp();case _UpdatePlan():
return updatePlan(_that.newPlan);case _LogOut():
return logOut(_that.reason);case _UpdateProfileStep():
return updateProfileStep(_that.newStep);case _SetAuthenticated():
return setAuthenticated(_that.accessToken,_that.refreshToken,_that.profileStep,_that.plan,_that.accessExpIso,_that.refreshExpIso);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initApp,TResult? Function( String newPlan)?  updatePlan,TResult? Function( AuthLogoutReason reason)?  logOut,TResult? Function( int newStep)?  updateProfileStep,TResult? Function( String accessToken,  String refreshToken,  int profileStep,  String plan,  String accessExpIso,  String refreshExpIso)?  setAuthenticated,}) {final _that = this;
switch (_that) {
case _InitApp() when initApp != null:
return initApp();case _UpdatePlan() when updatePlan != null:
return updatePlan(_that.newPlan);case _LogOut() when logOut != null:
return logOut(_that.reason);case _UpdateProfileStep() when updateProfileStep != null:
return updateProfileStep(_that.newStep);case _SetAuthenticated() when setAuthenticated != null:
return setAuthenticated(_that.accessToken,_that.refreshToken,_that.profileStep,_that.plan,_that.accessExpIso,_that.refreshExpIso);case _:
  return null;

}
}

}

/// @nodoc


class _InitApp implements AuthEvent {
  const _InitApp();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitApp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.initApp()';
}


}




/// @nodoc


class _UpdatePlan implements AuthEvent {
  const _UpdatePlan({required this.newPlan});
  

 final  String newPlan;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePlanCopyWith<_UpdatePlan> get copyWith => __$UpdatePlanCopyWithImpl<_UpdatePlan>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePlan&&(identical(other.newPlan, newPlan) || other.newPlan == newPlan));
}


@override
int get hashCode => Object.hash(runtimeType,newPlan);

@override
String toString() {
  return 'AuthEvent.updatePlan(newPlan: $newPlan)';
}


}

/// @nodoc
abstract mixin class _$UpdatePlanCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$UpdatePlanCopyWith(_UpdatePlan value, $Res Function(_UpdatePlan) _then) = __$UpdatePlanCopyWithImpl;
@useResult
$Res call({
 String newPlan
});




}
/// @nodoc
class __$UpdatePlanCopyWithImpl<$Res>
    implements _$UpdatePlanCopyWith<$Res> {
  __$UpdatePlanCopyWithImpl(this._self, this._then);

  final _UpdatePlan _self;
  final $Res Function(_UpdatePlan) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newPlan = null,}) {
  return _then(_UpdatePlan(
newPlan: null == newPlan ? _self.newPlan : newPlan // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LogOut implements AuthEvent {
  const _LogOut({this.reason = AuthLogoutReason.manual});
  

@JsonKey() final  AuthLogoutReason reason;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogOutCopyWith<_LogOut> get copyWith => __$LogOutCopyWithImpl<_LogOut>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogOut&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'AuthEvent.logOut(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$LogOutCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$LogOutCopyWith(_LogOut value, $Res Function(_LogOut) _then) = __$LogOutCopyWithImpl;
@useResult
$Res call({
 AuthLogoutReason reason
});




}
/// @nodoc
class __$LogOutCopyWithImpl<$Res>
    implements _$LogOutCopyWith<$Res> {
  __$LogOutCopyWithImpl(this._self, this._then);

  final _LogOut _self;
  final $Res Function(_LogOut) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_LogOut(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AuthLogoutReason,
  ));
}


}

/// @nodoc


class _UpdateProfileStep implements AuthEvent {
  const _UpdateProfileStep({required this.newStep});
  

 final  int newStep;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfileStepCopyWith<_UpdateProfileStep> get copyWith => __$UpdateProfileStepCopyWithImpl<_UpdateProfileStep>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileStep&&(identical(other.newStep, newStep) || other.newStep == newStep));
}


@override
int get hashCode => Object.hash(runtimeType,newStep);

@override
String toString() {
  return 'AuthEvent.updateProfileStep(newStep: $newStep)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfileStepCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$UpdateProfileStepCopyWith(_UpdateProfileStep value, $Res Function(_UpdateProfileStep) _then) = __$UpdateProfileStepCopyWithImpl;
@useResult
$Res call({
 int newStep
});




}
/// @nodoc
class __$UpdateProfileStepCopyWithImpl<$Res>
    implements _$UpdateProfileStepCopyWith<$Res> {
  __$UpdateProfileStepCopyWithImpl(this._self, this._then);

  final _UpdateProfileStep _self;
  final $Res Function(_UpdateProfileStep) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? newStep = null,}) {
  return _then(_UpdateProfileStep(
newStep: null == newStep ? _self.newStep : newStep // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _SetAuthenticated implements AuthEvent {
  const _SetAuthenticated({required this.accessToken, required this.refreshToken, required this.profileStep, required this.plan, required this.accessExpIso, required this.refreshExpIso});
  

 final  String accessToken;
 final  String refreshToken;
 final  int profileStep;
 final  String plan;
 final  String accessExpIso;
 final  String refreshExpIso;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetAuthenticatedCopyWith<_SetAuthenticated> get copyWith => __$SetAuthenticatedCopyWithImpl<_SetAuthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetAuthenticated&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.refreshToken, refreshToken) || other.refreshToken == refreshToken)&&(identical(other.profileStep, profileStep) || other.profileStep == profileStep)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.accessExpIso, accessExpIso) || other.accessExpIso == accessExpIso)&&(identical(other.refreshExpIso, refreshExpIso) || other.refreshExpIso == refreshExpIso));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,refreshToken,profileStep,plan,accessExpIso,refreshExpIso);

@override
String toString() {
  return 'AuthEvent.setAuthenticated(accessToken: $accessToken, refreshToken: $refreshToken, profileStep: $profileStep, plan: $plan, accessExpIso: $accessExpIso, refreshExpIso: $refreshExpIso)';
}


}

/// @nodoc
abstract mixin class _$SetAuthenticatedCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory _$SetAuthenticatedCopyWith(_SetAuthenticated value, $Res Function(_SetAuthenticated) _then) = __$SetAuthenticatedCopyWithImpl;
@useResult
$Res call({
 String accessToken, String refreshToken, int profileStep, String plan, String accessExpIso, String refreshExpIso
});




}
/// @nodoc
class __$SetAuthenticatedCopyWithImpl<$Res>
    implements _$SetAuthenticatedCopyWith<$Res> {
  __$SetAuthenticatedCopyWithImpl(this._self, this._then);

  final _SetAuthenticated _self;
  final $Res Function(_SetAuthenticated) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? refreshToken = null,Object? profileStep = null,Object? plan = null,Object? accessExpIso = null,Object? refreshExpIso = null,}) {
  return _then(_SetAuthenticated(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,refreshToken: null == refreshToken ? _self.refreshToken : refreshToken // ignore: cast_nullable_to_non_nullable
as String,profileStep: null == profileStep ? _self.profileStep : profileStep // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String,accessExpIso: null == accessExpIso ? _self.accessExpIso : accessExpIso // ignore: cast_nullable_to_non_nullable
as String,refreshExpIso: null == refreshExpIso ? _self.refreshExpIso : refreshExpIso // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AuthState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState()';
}


}

/// @nodoc
class $AuthStateCopyWith<$Res>  {
$AuthStateCopyWith(AuthState _, $Res Function(AuthState) __);
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Authenticated value)?  authenticated,TResult Function( _Unauthenticated value)?  unauthenticated,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Authenticated value)  authenticated,required TResult Function( _Unauthenticated value)  unauthenticated,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Authenticated():
return authenticated(_that);case _Unauthenticated():
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Authenticated value)?  authenticated,TResult? Function( _Unauthenticated value)?  unauthenticated,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Authenticated() when authenticated != null:
return authenticated(_that);case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( int profileSteps,  String plan)?  authenticated,TResult Function( AuthLogoutReason reason)?  unauthenticated,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Authenticated() when authenticated != null:
return authenticated(_that.profileSteps,_that.plan);case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( int profileSteps,  String plan)  authenticated,required TResult Function( AuthLogoutReason reason)  unauthenticated,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _Loading():
return loading();case _Authenticated():
return authenticated(_that.profileSteps,_that.plan);case _Unauthenticated():
return unauthenticated(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( int profileSteps,  String plan)?  authenticated,TResult? Function( AuthLogoutReason reason)?  unauthenticated,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _Loading() when loading != null:
return loading();case _Authenticated() when authenticated != null:
return authenticated(_that.profileSteps,_that.plan);case _Unauthenticated() when unauthenticated != null:
return unauthenticated(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AuthState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.initial()';
}


}




/// @nodoc


class _Loading implements AuthState {
  const _Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthState.loading()';
}


}




/// @nodoc


class _Authenticated implements AuthState {
  const _Authenticated({required this.profileSteps, this.plan = 'free'});
  

 final  int profileSteps;
@JsonKey() final  String plan;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthenticatedCopyWith<_Authenticated> get copyWith => __$AuthenticatedCopyWithImpl<_Authenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Authenticated&&(identical(other.profileSteps, profileSteps) || other.profileSteps == profileSteps)&&(identical(other.plan, plan) || other.plan == plan));
}


@override
int get hashCode => Object.hash(runtimeType,profileSteps,plan);

@override
String toString() {
  return 'AuthState.authenticated(profileSteps: $profileSteps, plan: $plan)';
}


}

/// @nodoc
abstract mixin class _$AuthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthenticatedCopyWith(_Authenticated value, $Res Function(_Authenticated) _then) = __$AuthenticatedCopyWithImpl;
@useResult
$Res call({
 int profileSteps, String plan
});




}
/// @nodoc
class __$AuthenticatedCopyWithImpl<$Res>
    implements _$AuthenticatedCopyWith<$Res> {
  __$AuthenticatedCopyWithImpl(this._self, this._then);

  final _Authenticated _self;
  final $Res Function(_Authenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profileSteps = null,Object? plan = null,}) {
  return _then(_Authenticated(
profileSteps: null == profileSteps ? _self.profileSteps : profileSteps // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Unauthenticated implements AuthState {
  const _Unauthenticated({required this.reason});
  

 final  AuthLogoutReason reason;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnauthenticatedCopyWith<_Unauthenticated> get copyWith => __$UnauthenticatedCopyWithImpl<_Unauthenticated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unauthenticated&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'AuthState.unauthenticated(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$UnauthenticatedCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$UnauthenticatedCopyWith(_Unauthenticated value, $Res Function(_Unauthenticated) _then) = __$UnauthenticatedCopyWithImpl;
@useResult
$Res call({
 AuthLogoutReason reason
});




}
/// @nodoc
class __$UnauthenticatedCopyWithImpl<$Res>
    implements _$UnauthenticatedCopyWith<$Res> {
  __$UnauthenticatedCopyWithImpl(this._self, this._then);

  final _Unauthenticated _self;
  final $Res Function(_Unauthenticated) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_Unauthenticated(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as AuthLogoutReason,
  ));
}


}

// dart format on
