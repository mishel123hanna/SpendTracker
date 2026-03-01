// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_edit_recurring_item_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddEditRecurringItemState {

 String? get title; String? get amount; Recurrence get recurrence; DateTime? get startDate; bool get isActive; String? get titleError; String? get amountError; String? get generalError; bool get isLoading; bool get isSaved;
/// Create a copy of AddEditRecurringItemState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddEditRecurringItemStateCopyWith<AddEditRecurringItemState> get copyWith => _$AddEditRecurringItemStateCopyWithImpl<AddEditRecurringItemState>(this as AddEditRecurringItemState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddEditRecurringItemState&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.titleError, titleError) || other.titleError == titleError)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}


@override
int get hashCode => Object.hash(runtimeType,title,amount,recurrence,startDate,isActive,titleError,amountError,generalError,isLoading,isSaved);

@override
String toString() {
  return 'AddEditRecurringItemState(title: $title, amount: $amount, recurrence: $recurrence, startDate: $startDate, isActive: $isActive, titleError: $titleError, amountError: $amountError, generalError: $generalError, isLoading: $isLoading, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class $AddEditRecurringItemStateCopyWith<$Res>  {
  factory $AddEditRecurringItemStateCopyWith(AddEditRecurringItemState value, $Res Function(AddEditRecurringItemState) _then) = _$AddEditRecurringItemStateCopyWithImpl;
@useResult
$Res call({
 String? title, String? amount, Recurrence recurrence, DateTime? startDate, bool isActive, String? titleError, String? amountError, String? generalError, bool isLoading, bool isSaved
});




}
/// @nodoc
class _$AddEditRecurringItemStateCopyWithImpl<$Res>
    implements $AddEditRecurringItemStateCopyWith<$Res> {
  _$AddEditRecurringItemStateCopyWithImpl(this._self, this._then);

  final AddEditRecurringItemState _self;
  final $Res Function(AddEditRecurringItemState) _then;

/// Create a copy of AddEditRecurringItemState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? amount = freezed,Object? recurrence = null,Object? startDate = freezed,Object? isActive = null,Object? titleError = freezed,Object? amountError = freezed,Object? generalError = freezed,Object? isLoading = null,Object? isSaved = null,}) {
  return _then(_self.copyWith(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,titleError: freezed == titleError ? _self.titleError : titleError // ignore: cast_nullable_to_non_nullable
as String?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AddEditRecurringItemState].
extension AddEditRecurringItemStatePatterns on AddEditRecurringItemState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddEditRecurringItemState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddEditRecurringItemState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddEditRecurringItemState value)  $default,){
final _that = this;
switch (_that) {
case _AddEditRecurringItemState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddEditRecurringItemState value)?  $default,){
final _that = this;
switch (_that) {
case _AddEditRecurringItemState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  bool isActive,  String? titleError,  String? amountError,  String? generalError,  bool isLoading,  bool isSaved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddEditRecurringItemState() when $default != null:
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.isActive,_that.titleError,_that.amountError,_that.generalError,_that.isLoading,_that.isSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  bool isActive,  String? titleError,  String? amountError,  String? generalError,  bool isLoading,  bool isSaved)  $default,) {final _that = this;
switch (_that) {
case _AddEditRecurringItemState():
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.isActive,_that.titleError,_that.amountError,_that.generalError,_that.isLoading,_that.isSaved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? amount,  Recurrence recurrence,  DateTime? startDate,  bool isActive,  String? titleError,  String? amountError,  String? generalError,  bool isLoading,  bool isSaved)?  $default,) {final _that = this;
switch (_that) {
case _AddEditRecurringItemState() when $default != null:
return $default(_that.title,_that.amount,_that.recurrence,_that.startDate,_that.isActive,_that.titleError,_that.amountError,_that.generalError,_that.isLoading,_that.isSaved);case _:
  return null;

}
}

}

/// @nodoc


class _AddEditRecurringItemState implements AddEditRecurringItemState {
  const _AddEditRecurringItemState({this.title, this.amount, this.recurrence = Recurrence.daily, this.startDate, this.isActive = true, this.titleError, this.amountError, this.generalError, this.isLoading = false, this.isSaved = false});
  

@override final  String? title;
@override final  String? amount;
@override@JsonKey() final  Recurrence recurrence;
@override final  DateTime? startDate;
@override@JsonKey() final  bool isActive;
@override final  String? titleError;
@override final  String? amountError;
@override final  String? generalError;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSaved;

/// Create a copy of AddEditRecurringItemState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddEditRecurringItemStateCopyWith<_AddEditRecurringItemState> get copyWith => __$AddEditRecurringItemStateCopyWithImpl<_AddEditRecurringItemState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddEditRecurringItemState&&(identical(other.title, title) || other.title == title)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.recurrence, recurrence) || other.recurrence == recurrence)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.titleError, titleError) || other.titleError == titleError)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaved, isSaved) || other.isSaved == isSaved));
}


@override
int get hashCode => Object.hash(runtimeType,title,amount,recurrence,startDate,isActive,titleError,amountError,generalError,isLoading,isSaved);

@override
String toString() {
  return 'AddEditRecurringItemState(title: $title, amount: $amount, recurrence: $recurrence, startDate: $startDate, isActive: $isActive, titleError: $titleError, amountError: $amountError, generalError: $generalError, isLoading: $isLoading, isSaved: $isSaved)';
}


}

/// @nodoc
abstract mixin class _$AddEditRecurringItemStateCopyWith<$Res> implements $AddEditRecurringItemStateCopyWith<$Res> {
  factory _$AddEditRecurringItemStateCopyWith(_AddEditRecurringItemState value, $Res Function(_AddEditRecurringItemState) _then) = __$AddEditRecurringItemStateCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? amount, Recurrence recurrence, DateTime? startDate, bool isActive, String? titleError, String? amountError, String? generalError, bool isLoading, bool isSaved
});




}
/// @nodoc
class __$AddEditRecurringItemStateCopyWithImpl<$Res>
    implements _$AddEditRecurringItemStateCopyWith<$Res> {
  __$AddEditRecurringItemStateCopyWithImpl(this._self, this._then);

  final _AddEditRecurringItemState _self;
  final $Res Function(_AddEditRecurringItemState) _then;

/// Create a copy of AddEditRecurringItemState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? amount = freezed,Object? recurrence = null,Object? startDate = freezed,Object? isActive = null,Object? titleError = freezed,Object? amountError = freezed,Object? generalError = freezed,Object? isLoading = null,Object? isSaved = null,}) {
  return _then(_AddEditRecurringItemState(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String?,recurrence: null == recurrence ? _self.recurrence : recurrence // ignore: cast_nullable_to_non_nullable
as Recurrence,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,titleError: freezed == titleError ? _self.titleError : titleError // ignore: cast_nullable_to_non_nullable
as String?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaved: null == isSaved ? _self.isSaved : isSaved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
