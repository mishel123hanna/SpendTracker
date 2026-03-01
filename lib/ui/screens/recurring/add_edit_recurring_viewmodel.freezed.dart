// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_edit_recurring_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddEditRecurringState {

 String? get title; String? get amount; Recurrence get recurrence; DateTime? get startDate; String? get titleError; String? get amountError; String? get generalError; bool get isLoading;
/// Create a copy of AddEditRecurringState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddEditRecurringStateCopyWith<AddEditRecurringState> get copyWith => _$AddEditRecurringStateCopyWithImpl<AddEditRecurringState>(this as AddEditRecurringState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddEditRecurringState&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.titleError, titleError) || other.titleError == titleError)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,title,amount,recurrence,startDate,titleError,amountError,generalError,isLoading);

@override
String toString() {
  return 'AddEditRecurringState(title: $title, amount: $amount, recurrence: $recurrence, startDate: $startDate, titleError: $titleError, amountError: $amountError, generalError: $generalError, isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $AddEditRecurringStateCopyWith<$Res>  {
  factory $AddEditRecurringStateCopyWith(AddEditRecurringState value, $Res Function(AddEditRecurringState) _then) = _$AddEditRecurringStateCopyWithImpl;
@useResult
$Res call({
 String? title, String? amount, Recurrence recurrence, DateTime? startDate, String? titleError, String? amountError, String? generalError, bool isLoading
});




}
/// @nodoc
class _$AddEditRecurringStateCopyWithImpl<$Res>
    implements $AddEditRecurringStateCopyWith<$Res> {
  _$AddEditRecurringStateCopyWithImpl(this._self, this._then);

  final AddEditRecurringState _self;
  final $Res Function(AddEditRecurringState) _then;

/// Create a copy of AddEditRecurringState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? amount = freezed,Object? recurrence = null,Object? startDate = freezed,Object? titleError = freezed,Object? amountError = freezed,Object? generalError = freezed,Object? isLoading = null,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,titleError: freezed == titleError ? _self.titleError : titleError // ignore: cast_nullable_to_non_nullable
as String?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AddEditRecurringState].
extension AddEditRecurringStatePatterns on AddEditRecurringState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddEditRecurringState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddEditRecurringState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddEditRecurringState value)  $default,){
final _that = this;
switch (_that) {
case _AddEditRecurringState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddEditRecurringState value)?  $default,){
final _that = this;
switch (_that) {
case _AddEditRecurringState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  String? titleError,  String? amountError,  String? generalError,  bool isLoading)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddEditRecurringState() when $default != null:
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.titleError,_that.amountError,_that.generalError,_that.isLoading);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  String? titleError,  String? amountError,  String? generalError,  bool isLoading)  $default,) {final _that = this;
switch (_that) {
case _AddEditRecurringState():
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.titleError,_that.amountError,_that.generalError,_that.isLoading);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  String? titleError,  String? amountError,  String? generalError,  bool isLoading)?  $default,) {final _that = this;
switch (_that) {
case _AddEditRecurringState() when $default != null:
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.titleError,_that.amountError,_that.generalError,_that.isLoading);case _:
  return null;

}
}

}

/// @nodoc


class _AddEditRecurringState implements AddEditRecurringState {
  const _AddEditRecurringState({this.title, this.amount, this.recurrence = Recurrence.daily, this.startDate, this.titleError, this.amountError, this.generalError, this.isLoading = false});
  

@override final  String? title;
@override final  String? amount;
@override@JsonKey() final  Recurrence recurrence;
@override final  DateTime? startDate;
@override final  String? titleError;
@override final  String? amountError;
@override final  String? generalError;
@override@JsonKey() final  bool isLoading;

/// Create a copy of AddEditRecurringState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddEditRecurringStateCopyWith<_AddEditRecurringState> get copyWith => __$AddEditRecurringStateCopyWithImpl<_AddEditRecurringState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddEditRecurringState&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.titleError, titleError) || other.titleError == titleError)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,title,amount,recurrence,startDate,titleError,amountError,generalError,isLoading);

@override
String toString() {
  return 'AddEditRecurringState(title: $title, amount: $amount, recurrence: $recurrence, startDate: $startDate, titleError: $titleError, amountError: $amountError, generalError: $generalError, isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class _$AddEditRecurringStateCopyWith<$Res> implements $AddEditRecurringStateCopyWith<$Res> {
  factory _$AddEditRecurringStateCopyWith(_AddEditRecurringState value, $Res Function(_AddEditRecurringState) _then) = __$AddEditRecurringStateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? amount, Recurrence recurrence, DateTime? startDate, String? titleError, String? amountError, String? generalError, bool isLoading
});




}
/// @nodoc
class __$AddEditRecurringStateCopyWithImpl<$Res>
    implements _$AddEditRecurringStateCopyWith<$Res> {
  __$AddEditRecurringStateCopyWithImpl(this._self, this._then);

  final _AddEditRecurringState _self;
  final $Res Function(_AddEditRecurringState) _then;

/// Create a copy of AddEditRecurringState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? amount = freezed,Object? recurrence = null,Object? startDate = freezed,Object? titleError = freezed,Object? amountError = freezed,Object? generalError = freezed,Object? isLoading = null,}) {
  return _then(_AddEditRecurringState(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,titleError: freezed == titleError ? _self.titleError : titleError // ignore: cast_nullable_to_non_nullable
as String?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
