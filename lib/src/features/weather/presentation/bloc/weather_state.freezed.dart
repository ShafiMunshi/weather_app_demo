// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherState {

 DataState<WeatherEntity>? get weather; DataState<int>? get batteryLevel;
/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherStateCopyWith<WeatherState> get copyWith => _$WeatherStateCopyWithImpl<WeatherState>(this as WeatherState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherState&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel));
}


@override
int get hashCode => Object.hash(runtimeType,weather,batteryLevel);

@override
String toString() {
  return 'WeatherState(weather: $weather, batteryLevel: $batteryLevel)';
}


}

/// @nodoc
abstract mixin class $WeatherStateCopyWith<$Res>  {
  factory $WeatherStateCopyWith(WeatherState value, $Res Function(WeatherState) _then) = _$WeatherStateCopyWithImpl;
@useResult
$Res call({
 DataState<WeatherEntity>? weather, DataState<int>? batteryLevel
});


$DataStateCopyWith<WeatherEntity, $Res>? get weather;$DataStateCopyWith<int, $Res>? get batteryLevel;

}
/// @nodoc
class _$WeatherStateCopyWithImpl<$Res>
    implements $WeatherStateCopyWith<$Res> {
  _$WeatherStateCopyWithImpl(this._self, this._then);

  final WeatherState _self;
  final $Res Function(WeatherState) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weather = freezed,Object? batteryLevel = freezed,}) {
  return _then(_self.copyWith(
weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as DataState<WeatherEntity>?,batteryLevel: freezed == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as DataState<int>?,
  ));
}
/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataStateCopyWith<WeatherEntity, $Res>? get weather {
    if (_self.weather == null) {
    return null;
  }

  return $DataStateCopyWith<WeatherEntity, $Res>(_self.weather!, (value) {
    return _then(_self.copyWith(weather: value));
  });
}/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataStateCopyWith<int, $Res>? get batteryLevel {
    if (_self.batteryLevel == null) {
    return null;
  }

  return $DataStateCopyWith<int, $Res>(_self.batteryLevel!, (value) {
    return _then(_self.copyWith(batteryLevel: value));
  });
}
}


/// Adds pattern-matching-related methods to [WeatherState].
extension WeatherStatePatterns on WeatherState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherState value)  $default,){
final _that = this;
switch (_that) {
case _WeatherState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherState value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DataState<WeatherEntity>? weather,  DataState<int>? batteryLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherState() when $default != null:
return $default(_that.weather,_that.batteryLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DataState<WeatherEntity>? weather,  DataState<int>? batteryLevel)  $default,) {final _that = this;
switch (_that) {
case _WeatherState():
return $default(_that.weather,_that.batteryLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DataState<WeatherEntity>? weather,  DataState<int>? batteryLevel)?  $default,) {final _that = this;
switch (_that) {
case _WeatherState() when $default != null:
return $default(_that.weather,_that.batteryLevel);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherState implements WeatherState {
  const _WeatherState({this.weather, this.batteryLevel});
  

@override final  DataState<WeatherEntity>? weather;
@override final  DataState<int>? batteryLevel;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherStateCopyWith<_WeatherState> get copyWith => __$WeatherStateCopyWithImpl<_WeatherState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherState&&(identical(other.weather, weather) || other.weather == weather)&&(identical(other.batteryLevel, batteryLevel) || other.batteryLevel == batteryLevel));
}


@override
int get hashCode => Object.hash(runtimeType,weather,batteryLevel);

@override
String toString() {
  return 'WeatherState(weather: $weather, batteryLevel: $batteryLevel)';
}


}

/// @nodoc
abstract mixin class _$WeatherStateCopyWith<$Res> implements $WeatherStateCopyWith<$Res> {
  factory _$WeatherStateCopyWith(_WeatherState value, $Res Function(_WeatherState) _then) = __$WeatherStateCopyWithImpl;
@override @useResult
$Res call({
 DataState<WeatherEntity>? weather, DataState<int>? batteryLevel
});


@override $DataStateCopyWith<WeatherEntity, $Res>? get weather;@override $DataStateCopyWith<int, $Res>? get batteryLevel;

}
/// @nodoc
class __$WeatherStateCopyWithImpl<$Res>
    implements _$WeatherStateCopyWith<$Res> {
  __$WeatherStateCopyWithImpl(this._self, this._then);

  final _WeatherState _self;
  final $Res Function(_WeatherState) _then;

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weather = freezed,Object? batteryLevel = freezed,}) {
  return _then(_WeatherState(
weather: freezed == weather ? _self.weather : weather // ignore: cast_nullable_to_non_nullable
as DataState<WeatherEntity>?,batteryLevel: freezed == batteryLevel ? _self.batteryLevel : batteryLevel // ignore: cast_nullable_to_non_nullable
as DataState<int>?,
  ));
}

/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataStateCopyWith<WeatherEntity, $Res>? get weather {
    if (_self.weather == null) {
    return null;
  }

  return $DataStateCopyWith<WeatherEntity, $Res>(_self.weather!, (value) {
    return _then(_self.copyWith(weather: value));
  });
}/// Create a copy of WeatherState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataStateCopyWith<int, $Res>? get batteryLevel {
    if (_self.batteryLevel == null) {
    return null;
  }

  return $DataStateCopyWith<int, $Res>(_self.batteryLevel!, (value) {
    return _then(_self.copyWith(batteryLevel: value));
  });
}
}

// dart format on
