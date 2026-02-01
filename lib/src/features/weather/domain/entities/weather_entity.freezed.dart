// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'weather_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WeatherEntity {

 double get temperature; double get tempMin; double get tempMax; double get feelsLike; int get humidity; double get windSpeed; String get weatherMain;// e.g. Haze
 String get weatherDescription;// e.g. haze
 int get cloudPercentage; String get country;
/// Create a copy of WeatherEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherEntityCopyWith<WeatherEntity> get copyWith => _$WeatherEntityCopyWithImpl<WeatherEntity>(this as WeatherEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherEntity&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.tempMin, tempMin) || other.tempMin == tempMin)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax)&&(identical(other.feelsLike, feelsLike) || other.feelsLike == feelsLike)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.weatherMain, weatherMain) || other.weatherMain == weatherMain)&&(identical(other.weatherDescription, weatherDescription) || other.weatherDescription == weatherDescription)&&(identical(other.cloudPercentage, cloudPercentage) || other.cloudPercentage == cloudPercentage)&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode => Object.hash(runtimeType,temperature,tempMin,tempMax,feelsLike,humidity,windSpeed,weatherMain,weatherDescription,cloudPercentage,country);

@override
String toString() {
  return 'WeatherEntity(temperature: $temperature, tempMin: $tempMin, tempMax: $tempMax, feelsLike: $feelsLike, humidity: $humidity, windSpeed: $windSpeed, weatherMain: $weatherMain, weatherDescription: $weatherDescription, cloudPercentage: $cloudPercentage, country: $country)';
}


}

/// @nodoc
abstract mixin class $WeatherEntityCopyWith<$Res>  {
  factory $WeatherEntityCopyWith(WeatherEntity value, $Res Function(WeatherEntity) _then) = _$WeatherEntityCopyWithImpl;
@useResult
$Res call({
 double temperature, double tempMin, double tempMax, double feelsLike, int humidity, double windSpeed, String weatherMain, String weatherDescription, int cloudPercentage, String country
});




}
/// @nodoc
class _$WeatherEntityCopyWithImpl<$Res>
    implements $WeatherEntityCopyWith<$Res> {
  _$WeatherEntityCopyWithImpl(this._self, this._then);

  final WeatherEntity _self;
  final $Res Function(WeatherEntity) _then;

/// Create a copy of WeatherEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? tempMin = null,Object? tempMax = null,Object? feelsLike = null,Object? humidity = null,Object? windSpeed = null,Object? weatherMain = null,Object? weatherDescription = null,Object? cloudPercentage = null,Object? country = null,}) {
  return _then(_self.copyWith(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,tempMin: null == tempMin ? _self.tempMin : tempMin // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,feelsLike: null == feelsLike ? _self.feelsLike : feelsLike // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,weatherMain: null == weatherMain ? _self.weatherMain : weatherMain // ignore: cast_nullable_to_non_nullable
as String,weatherDescription: null == weatherDescription ? _self.weatherDescription : weatherDescription // ignore: cast_nullable_to_non_nullable
as String,cloudPercentage: null == cloudPercentage ? _self.cloudPercentage : cloudPercentage // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WeatherEntity].
extension WeatherEntityPatterns on WeatherEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeatherEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeatherEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeatherEntity value)  $default,){
final _that = this;
switch (_that) {
case _WeatherEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeatherEntity value)?  $default,){
final _that = this;
switch (_that) {
case _WeatherEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temperature,  double tempMin,  double tempMax,  double feelsLike,  int humidity,  double windSpeed,  String weatherMain,  String weatherDescription,  int cloudPercentage,  String country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeatherEntity() when $default != null:
return $default(_that.temperature,_that.tempMin,_that.tempMax,_that.feelsLike,_that.humidity,_that.windSpeed,_that.weatherMain,_that.weatherDescription,_that.cloudPercentage,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temperature,  double tempMin,  double tempMax,  double feelsLike,  int humidity,  double windSpeed,  String weatherMain,  String weatherDescription,  int cloudPercentage,  String country)  $default,) {final _that = this;
switch (_that) {
case _WeatherEntity():
return $default(_that.temperature,_that.tempMin,_that.tempMax,_that.feelsLike,_that.humidity,_that.windSpeed,_that.weatherMain,_that.weatherDescription,_that.cloudPercentage,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temperature,  double tempMin,  double tempMax,  double feelsLike,  int humidity,  double windSpeed,  String weatherMain,  String weatherDescription,  int cloudPercentage,  String country)?  $default,) {final _that = this;
switch (_that) {
case _WeatherEntity() when $default != null:
return $default(_that.temperature,_that.tempMin,_that.tempMax,_that.feelsLike,_that.humidity,_that.windSpeed,_that.weatherMain,_that.weatherDescription,_that.cloudPercentage,_that.country);case _:
  return null;

}
}

}

/// @nodoc


class _WeatherEntity implements WeatherEntity {
  const _WeatherEntity({required this.temperature, required this.tempMin, required this.tempMax, required this.feelsLike, required this.humidity, required this.windSpeed, required this.weatherMain, required this.weatherDescription, required this.cloudPercentage, required this.country});
  

@override final  double temperature;
@override final  double tempMin;
@override final  double tempMax;
@override final  double feelsLike;
@override final  int humidity;
@override final  double windSpeed;
@override final  String weatherMain;
// e.g. Haze
@override final  String weatherDescription;
// e.g. haze
@override final  int cloudPercentage;
@override final  String country;

/// Create a copy of WeatherEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeatherEntityCopyWith<_WeatherEntity> get copyWith => __$WeatherEntityCopyWithImpl<_WeatherEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeatherEntity&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.tempMin, tempMin) || other.tempMin == tempMin)&&(identical(other.tempMax, tempMax) || other.tempMax == tempMax)&&(identical(other.feelsLike, feelsLike) || other.feelsLike == feelsLike)&&(identical(other.humidity, humidity) || other.humidity == humidity)&&(identical(other.windSpeed, windSpeed) || other.windSpeed == windSpeed)&&(identical(other.weatherMain, weatherMain) || other.weatherMain == weatherMain)&&(identical(other.weatherDescription, weatherDescription) || other.weatherDescription == weatherDescription)&&(identical(other.cloudPercentage, cloudPercentage) || other.cloudPercentage == cloudPercentage)&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode => Object.hash(runtimeType,temperature,tempMin,tempMax,feelsLike,humidity,windSpeed,weatherMain,weatherDescription,cloudPercentage,country);

@override
String toString() {
  return 'WeatherEntity(temperature: $temperature, tempMin: $tempMin, tempMax: $tempMax, feelsLike: $feelsLike, humidity: $humidity, windSpeed: $windSpeed, weatherMain: $weatherMain, weatherDescription: $weatherDescription, cloudPercentage: $cloudPercentage, country: $country)';
}


}

/// @nodoc
abstract mixin class _$WeatherEntityCopyWith<$Res> implements $WeatherEntityCopyWith<$Res> {
  factory _$WeatherEntityCopyWith(_WeatherEntity value, $Res Function(_WeatherEntity) _then) = __$WeatherEntityCopyWithImpl;
@override @useResult
$Res call({
 double temperature, double tempMin, double tempMax, double feelsLike, int humidity, double windSpeed, String weatherMain, String weatherDescription, int cloudPercentage, String country
});




}
/// @nodoc
class __$WeatherEntityCopyWithImpl<$Res>
    implements _$WeatherEntityCopyWith<$Res> {
  __$WeatherEntityCopyWithImpl(this._self, this._then);

  final _WeatherEntity _self;
  final $Res Function(_WeatherEntity) _then;

/// Create a copy of WeatherEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? tempMin = null,Object? tempMax = null,Object? feelsLike = null,Object? humidity = null,Object? windSpeed = null,Object? weatherMain = null,Object? weatherDescription = null,Object? cloudPercentage = null,Object? country = null,}) {
  return _then(_WeatherEntity(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,tempMin: null == tempMin ? _self.tempMin : tempMin // ignore: cast_nullable_to_non_nullable
as double,tempMax: null == tempMax ? _self.tempMax : tempMax // ignore: cast_nullable_to_non_nullable
as double,feelsLike: null == feelsLike ? _self.feelsLike : feelsLike // ignore: cast_nullable_to_non_nullable
as double,humidity: null == humidity ? _self.humidity : humidity // ignore: cast_nullable_to_non_nullable
as int,windSpeed: null == windSpeed ? _self.windSpeed : windSpeed // ignore: cast_nullable_to_non_nullable
as double,weatherMain: null == weatherMain ? _self.weatherMain : weatherMain // ignore: cast_nullable_to_non_nullable
as String,weatherDescription: null == weatherDescription ? _self.weatherDescription : weatherDescription // ignore: cast_nullable_to_non_nullable
as String,cloudPercentage: null == cloudPercentage ? _self.cloudPercentage : cloudPercentage // ignore: cast_nullable_to_non_nullable
as int,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
