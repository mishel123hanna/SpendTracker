// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_edit_expense_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddEditExpenseState {

 bool get isLoading; Expense? get initialExpense; String get amount; String get note; DateTime? get date; String? get amountError; String? get generalError;
/// Create a copy of AddEditExpenseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddEditExpenseStateCopyWith<AddEditExpenseState> get copyWith => _$AddEditExpenseStateCopyWithImpl<AddEditExpenseState>(this as AddEditExpenseState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddEditExpenseState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.initialExpense, initialExpense) || other.initialExpense == initialExpense)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note)&&(identical(other.date, date) || other.date == date)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,initialExpense,amount,note,date,amountError,generalError);

@override
String toString() {
  return 'AddEditExpenseState(isLoading: $isLoading, initialExpense: $initialExpense, amount: $amount, note: $note, date: $date, amountError: $amountError, generalError: $generalError)';
}


}

/// @nodoc
abstract mixin class $AddEditExpenseStateCopyWith<$Res>  {
  factory $AddEditExpenseStateCopyWith(AddEditExpenseState value, $Res Function(AddEditExpenseState) _then) = _$AddEditExpenseStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, Expense? initialExpense, String amount, String note, DateTime? date, String? amountError, String? generalError
});




}
/// @nodoc
class _$AddEditExpenseStateCopyWithImpl<$Res>
    implements $AddEditExpenseStateCopyWith<$Res> {
  _$AddEditExpenseStateCopyWithImpl(this._self, this._then);

  final AddEditExpenseState _self;
  final $Res Function(AddEditExpenseState) _then;

/// Create a copy of AddEditExpenseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? initialExpense = freezed,Object? amount = null,Object? note = null,Object? date = freezed,Object? amountError = freezed,Object? generalError = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,initialExpense: freezed == initialExpense ? _self.initialExpense : initialExpense // ignore: cast_nullable_to_non_nullable
as Expense?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddEditExpenseState].
extension AddEditExpenseStatePatterns on AddEditExpenseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddEditExpenseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddEditExpenseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddEditExpenseState value)  $default,){
final _that = this;
switch (_that) {
case _AddEditExpenseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddEditExpenseState value)?  $default,){
final _that = this;
switch (_that) {
case _AddEditExpenseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isLoading,  Expense? initialExpense,  String amount,  String note,  DateTime? date,  String? amountError,  String? generalError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddEditExpenseState() when $default != null:
return $default(_that.isLoading,_that.initialExpense,_that.amount,_that.note,_that.date,_that.amountError,_that.generalError);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isLoading,  Expense? initialExpense,  String amount,  String note,  DateTime? date,  String? amountError,  String? generalError)  $default,) {final _that = this;
switch (_that) {
case _AddEditExpenseState():
return $default(_that.isLoading,_that.initialExpense,_that.amount,_that.note,_that.date,_that.amountError,_that.generalError);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isLoading,  Expense? initialExpense,  String amount,  String note,  DateTime? date,  String? amountError,  String? generalError)?  $default,) {final _that = this;
switch (_that) {
case _AddEditExpenseState() when $default != null:
return $default(_that.isLoading,_that.initialExpense,_that.amount,_that.note,_that.date,_that.amountError,_that.generalError);case _:
  return null;

}
}

}

/// @nodoc


class _AddEditExpenseState implements AddEditExpenseState {
  const _AddEditExpenseState({this.isLoading = false, this.initialExpense, this.amount = '', this.note = '', this.date, this.amountError, this.generalError});
  

@override@JsonKey() final  bool isLoading;
@override final  Expense? initialExpense;
@override@JsonKey() final  String amount;
@override@JsonKey() final  String note;
@override final  DateTime? date;
@override final  String? amountError;
@override final  String? generalError;

/// Create a copy of AddEditExpenseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddEditExpenseStateCopyWith<_AddEditExpenseState> get copyWith => __$AddEditExpenseStateCopyWithImpl<_AddEditExpenseState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddEditExpenseState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.initialExpense, initialExpense) || other.initialExpense == initialExpense)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.note, note) || other.note == note)&&(identical(other.date, date) || other.date == date)&&(identical(other.amountError, amountError) || other.amountError == amountError)&&(identical(other.generalError, generalError) || other.generalError == generalError));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,initialExpense,amount,note,date,amountError,generalError);

@override
String toString() {
  return 'AddEditExpenseState(isLoading: $isLoading, initialExpense: $initialExpense, amount: $amount, note: $note, date: $date, amountError: $amountError, generalError: $generalError)';
}


}

/// @nodoc
abstract mixin class _$AddEditExpenseStateCopyWith<$Res> implements $AddEditExpenseStateCopyWith<$Res> {
  factory _$AddEditExpenseStateCopyWith(_AddEditExpenseState value, $Res Function(_AddEditExpenseState) _then) = __$AddEditExpenseStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, Expense? initialExpense, String amount, String note, DateTime? date, String? amountError, String? generalError
});




}
/// @nodoc
class __$AddEditExpenseStateCopyWithImpl<$Res>
    implements _$AddEditExpenseStateCopyWith<$Res> {
  __$AddEditExpenseStateCopyWithImpl(this._self, this._then);

  final _AddEditExpenseState _self;
  final $Res Function(_AddEditExpenseState) _then;

/// Create a copy of AddEditExpenseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? initialExpense = freezed,Object? amount = null,Object? note = null,Object? date = freezed,Object? amountError = freezed,Object? generalError = freezed,}) {
  return _then(_AddEditExpenseState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,initialExpense: freezed == initialExpense ? _self.initialExpense : initialExpense // ignore: cast_nullable_to_non_nullable
as Expense?,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,amountError: freezed == amountError ? _self.amountError : amountError // ignore: cast_nullable_to_non_nullable
as String?,generalError: freezed == generalError ? _self.generalError : generalError // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
