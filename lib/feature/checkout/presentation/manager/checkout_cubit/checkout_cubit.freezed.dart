// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'checkout_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CheckoutState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckoutState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CheckoutState()';
}


}

/// @nodoc
class $CheckoutStateCopyWith<$Res>  {
$CheckoutStateCopyWith(CheckoutState _, $Res Function(CheckoutState) __);
}


/// Adds pattern-matching-related methods to [CheckoutState].
extension CheckoutStatePatterns on CheckoutState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,TResult Function( _Error value)?  error,TResult Function( _DataUpdated value)?  dataUpdated,TResult Function( _SuccessCart value)?  successCart,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _DataUpdated() when dataUpdated != null:
return dataUpdated(_that);case _SuccessCart() when successCart != null:
return successCart(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,required TResult Function( _Error value)  error,required TResult Function( _DataUpdated value)  dataUpdated,required TResult Function( _SuccessCart value)  successCart,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _Loading():
return loading(_that);case _Success():
return success(_that);case _Error():
return error(_that);case _DataUpdated():
return dataUpdated(_that);case _SuccessCart():
return successCart(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,TResult? Function( _Error value)?  error,TResult? Function( _DataUpdated value)?  dataUpdated,TResult? Function( _SuccessCart value)?  successCart,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _DataUpdated() when dataUpdated != null:
return dataUpdated(_that);case _SuccessCart() when successCart != null:
return successCart(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  initial,TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  loading,TResult Function( CheckoutResponseModel data)?  success,TResult Function( String message)?  error,TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  dataUpdated,TResult Function( String htmlData)?  successCart,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Loading() when loading != null:
return loading(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message);case _DataUpdated() when dataUpdated != null:
return dataUpdated(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _SuccessCart() when successCart != null:
return successCart(_that.htmlData);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)  initial,required TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)  loading,required TResult Function( CheckoutResponseModel data)  success,required TResult Function( String message)  error,required TResult Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)  dataUpdated,required TResult Function( String htmlData)  successCart,}) {final _that = this;
switch (_that) {
case _Initial():
return initial(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Loading():
return loading(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Success():
return success(_that.data);case _Error():
return error(_that.message);case _DataUpdated():
return dataUpdated(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _SuccessCart():
return successCart(_that.htmlData);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  initial,TResult? Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  loading,TResult? Function( CheckoutResponseModel data)?  success,TResult? Function( String message)?  error,TResult? Function( UserInfoModel? userInfo,  AddressInfoModel? addressInfo,  PaymentInfo? paymentInfo)?  dataUpdated,TResult? Function( String htmlData)?  successCart,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Loading() when loading != null:
return loading(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _Success() when success != null:
return success(_that.data);case _Error() when error != null:
return error(_that.message);case _DataUpdated() when dataUpdated != null:
return dataUpdated(_that.userInfo,_that.addressInfo,_that.paymentInfo);case _SuccessCart() when successCart != null:
return successCart(_that.htmlData);case _:
  return null;

}
}

}

/// @nodoc


class _Initial extends CheckoutState {
  const _Initial({this.userInfo, this.addressInfo, this.paymentInfo}): super._();
  

 final  UserInfoModel? userInfo;
 final  AddressInfoModel? addressInfo;
 final  PaymentInfo? paymentInfo;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InitialCopyWith<_Initial> get copyWith => __$InitialCopyWithImpl<_Initial>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial&&(identical(other.userInfo, userInfo) || other.userInfo == userInfo)&&(identical(other.addressInfo, addressInfo) || other.addressInfo == addressInfo)&&(identical(other.paymentInfo, paymentInfo) || other.paymentInfo == paymentInfo));
}


@override
int get hashCode => Object.hash(runtimeType,userInfo,addressInfo,paymentInfo);

@override
String toString() {
  return 'CheckoutState.initial(userInfo: $userInfo, addressInfo: $addressInfo, paymentInfo: $paymentInfo)';
}


}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) = __$InitialCopyWithImpl;
@useResult
$Res call({
 UserInfoModel? userInfo, AddressInfoModel? addressInfo, PaymentInfo? paymentInfo
});




}
/// @nodoc
class __$InitialCopyWithImpl<$Res>
    implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userInfo = freezed,Object? addressInfo = freezed,Object? paymentInfo = freezed,}) {
  return _then(_Initial(
userInfo: freezed == userInfo ? _self.userInfo : userInfo // ignore: cast_nullable_to_non_nullable
as UserInfoModel?,addressInfo: freezed == addressInfo ? _self.addressInfo : addressInfo // ignore: cast_nullable_to_non_nullable
as AddressInfoModel?,paymentInfo: freezed == paymentInfo ? _self.paymentInfo : paymentInfo // ignore: cast_nullable_to_non_nullable
as PaymentInfo?,
  ));
}


}

/// @nodoc


class _Loading extends CheckoutState {
  const _Loading({required this.userInfo, required this.addressInfo, required this.paymentInfo}): super._();
  

 final  UserInfoModel? userInfo;
 final  AddressInfoModel? addressInfo;
 final  PaymentInfo? paymentInfo;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadingCopyWith<_Loading> get copyWith => __$LoadingCopyWithImpl<_Loading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading&&(identical(other.userInfo, userInfo) || other.userInfo == userInfo)&&(identical(other.addressInfo, addressInfo) || other.addressInfo == addressInfo)&&(identical(other.paymentInfo, paymentInfo) || other.paymentInfo == paymentInfo));
}


@override
int get hashCode => Object.hash(runtimeType,userInfo,addressInfo,paymentInfo);

@override
String toString() {
  return 'CheckoutState.loading(userInfo: $userInfo, addressInfo: $addressInfo, paymentInfo: $paymentInfo)';
}


}

/// @nodoc
abstract mixin class _$LoadingCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$LoadingCopyWith(_Loading value, $Res Function(_Loading) _then) = __$LoadingCopyWithImpl;
@useResult
$Res call({
 UserInfoModel? userInfo, AddressInfoModel? addressInfo, PaymentInfo? paymentInfo
});




}
/// @nodoc
class __$LoadingCopyWithImpl<$Res>
    implements _$LoadingCopyWith<$Res> {
  __$LoadingCopyWithImpl(this._self, this._then);

  final _Loading _self;
  final $Res Function(_Loading) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userInfo = freezed,Object? addressInfo = freezed,Object? paymentInfo = freezed,}) {
  return _then(_Loading(
userInfo: freezed == userInfo ? _self.userInfo : userInfo // ignore: cast_nullable_to_non_nullable
as UserInfoModel?,addressInfo: freezed == addressInfo ? _self.addressInfo : addressInfo // ignore: cast_nullable_to_non_nullable
as AddressInfoModel?,paymentInfo: freezed == paymentInfo ? _self.paymentInfo : paymentInfo // ignore: cast_nullable_to_non_nullable
as PaymentInfo?,
  ));
}


}

/// @nodoc


class _Success extends CheckoutState {
  const _Success({required this.data}): super._();
  

 final  CheckoutResponseModel data;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'CheckoutState.success(data: $data)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 CheckoutResponseModel data
});




}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(_Success(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as CheckoutResponseModel,
  ));
}


}

/// @nodoc


class _Error extends CheckoutState {
  const _Error({required this.message}): super._();
  

 final  String message;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'CheckoutState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DataUpdated extends CheckoutState {
  const _DataUpdated({this.userInfo, this.addressInfo, this.paymentInfo}): super._();
  

 final  UserInfoModel? userInfo;
 final  AddressInfoModel? addressInfo;
 final  PaymentInfo? paymentInfo;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataUpdatedCopyWith<_DataUpdated> get copyWith => __$DataUpdatedCopyWithImpl<_DataUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataUpdated&&(identical(other.userInfo, userInfo) || other.userInfo == userInfo)&&(identical(other.addressInfo, addressInfo) || other.addressInfo == addressInfo)&&(identical(other.paymentInfo, paymentInfo) || other.paymentInfo == paymentInfo));
}


@override
int get hashCode => Object.hash(runtimeType,userInfo,addressInfo,paymentInfo);

@override
String toString() {
  return 'CheckoutState.dataUpdated(userInfo: $userInfo, addressInfo: $addressInfo, paymentInfo: $paymentInfo)';
}


}

/// @nodoc
abstract mixin class _$DataUpdatedCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$DataUpdatedCopyWith(_DataUpdated value, $Res Function(_DataUpdated) _then) = __$DataUpdatedCopyWithImpl;
@useResult
$Res call({
 UserInfoModel? userInfo, AddressInfoModel? addressInfo, PaymentInfo? paymentInfo
});




}
/// @nodoc
class __$DataUpdatedCopyWithImpl<$Res>
    implements _$DataUpdatedCopyWith<$Res> {
  __$DataUpdatedCopyWithImpl(this._self, this._then);

  final _DataUpdated _self;
  final $Res Function(_DataUpdated) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userInfo = freezed,Object? addressInfo = freezed,Object? paymentInfo = freezed,}) {
  return _then(_DataUpdated(
userInfo: freezed == userInfo ? _self.userInfo : userInfo // ignore: cast_nullable_to_non_nullable
as UserInfoModel?,addressInfo: freezed == addressInfo ? _self.addressInfo : addressInfo // ignore: cast_nullable_to_non_nullable
as AddressInfoModel?,paymentInfo: freezed == paymentInfo ? _self.paymentInfo : paymentInfo // ignore: cast_nullable_to_non_nullable
as PaymentInfo?,
  ));
}


}

/// @nodoc


class _SuccessCart extends CheckoutState {
  const _SuccessCart({required this.htmlData}): super._();
  

 final  String htmlData;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCartCopyWith<_SuccessCart> get copyWith => __$SuccessCartCopyWithImpl<_SuccessCart>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuccessCart&&(identical(other.htmlData, htmlData) || other.htmlData == htmlData));
}


@override
int get hashCode => Object.hash(runtimeType,htmlData);

@override
String toString() {
  return 'CheckoutState.successCart(htmlData: $htmlData)';
}


}

/// @nodoc
abstract mixin class _$SuccessCartCopyWith<$Res> implements $CheckoutStateCopyWith<$Res> {
  factory _$SuccessCartCopyWith(_SuccessCart value, $Res Function(_SuccessCart) _then) = __$SuccessCartCopyWithImpl;
@useResult
$Res call({
 String htmlData
});




}
/// @nodoc
class __$SuccessCartCopyWithImpl<$Res>
    implements _$SuccessCartCopyWith<$Res> {
  __$SuccessCartCopyWithImpl(this._self, this._then);

  final _SuccessCart _self;
  final $Res Function(_SuccessCart) _then;

/// Create a copy of CheckoutState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? htmlData = null,}) {
  return _then(_SuccessCart(
htmlData: null == htmlData ? _self.htmlData : htmlData // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
