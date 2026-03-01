// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recurring_items_viewmodel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecurringItemsState {

 List<RecurringItem> get items; bool get isLoading; String? get error;
/// Create a copy of RecurringItemsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecurringItemsStateCopyWith<RecurringItemsState> get copyWith => _$RecurringItemsStateCopyWithImpl<RecurringItemsState>(this as RecurringItemsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecurringItemsState&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),isLoading,error);

@override
String toString() {
  return 'RecurringItemsState(items: $items, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class $RecurringItemsStateCopyWith<$Res>  {
  factory $RecurringItemsStateCopyWith(RecurringItemsState value, $Res Function(RecurringItemsState) _then) = _$RecurringItemsStateCopyWithImpl;
@useResult
$Res call({
 List<RecurringItem> items, bool isLoading, String? error
});




}
/// @nodoc
class _$RecurringItemsStateCopyWithImpl<$Res>
    implements $RecurringItemsStateCopyWith<$Res> {
  _$RecurringItemsStateCopyWithImpl(this._self, this._then);

  final RecurringItemsState _self;
  final $Res Function(RecurringItemsState) _then;

/// Create a copy of RecurringItemsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RecurringItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RecurringItemsState].
extension RecurringItemsStatePatterns on RecurringItemsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecurringItemsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecurringItemsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecurringItemsState value)  $default,){
final _that = this;
switch (_that) {
case _RecurringItemsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecurringItemsState value)?  $default,){
final _that = this;
switch (_that) {
case _RecurringItemsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RecurringItem> items,  bool isLoading,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecurringItemsState() when $default != null:
return $default(_that.items,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RecurringItem> items,  bool isLoading,  String? error)  $default,) {final _that = this;
switch (_that) {
case _RecurringItemsState():
return $default(_that.items,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RecurringItem> items,  bool isLoading,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _RecurringItemsState() when $default != null:
return $default(_that.items,_that.isLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _RecurringItemsState implements RecurringItemsState {
  const _RecurringItemsState({final  List<RecurringItem> items = const [], this.isLoading = true, this.error}): _items = items;
  

 final  List<RecurringItem> _items;
@override@JsonKey() List<RecurringItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  bool isLoading;
@override final  String? error;

/// Create a copy of RecurringItemsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecurringItemsStateCopyWith<_RecurringItemsState> get copyWith => __$RecurringItemsStateCopyWithImpl<_RecurringItemsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecurringItemsState&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),isLoading,error);

@override
String toString() {
  return 'RecurringItemsState(items: $items, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$RecurringItemsStateCopyWith<$Res> implements $RecurringItemsStateCopyWith<$Res> {
  factory _$RecurringItemsStateCopyWith(_RecurringItemsState value, $Res Function(_RecurringItemsState) _then) = __$RecurringItemsStateCopyWithImpl;
@override @useResult
$Res call({
 List<RecurringItem> items, bool isLoading, String? error
});




}
/// @nodoc
class __$RecurringItemsStateCopyWithImpl<$Res>
    implements _$RecurringItemsStateCopyWith<$Res> {
  __$RecurringItemsStateCopyWithImpl(this._self, this._then);

  final _RecurringItemsState _self;
  final $Res Function(_RecurringItemsState) _then;

/// Create a copy of RecurringItemsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_RecurringItemsState(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RecurringItem>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
