// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'weather_model.dart';

class WeatherResponseMapper extends ClassMapperBase<WeatherResponse> {
  WeatherResponseMapper._();

  static WeatherResponseMapper? _instance;
  static WeatherResponseMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = WeatherResponseMapper._());
      MainDtoMapper.ensureInitialized();
      WeatherDtoMapper.ensureInitialized();
      WindDtoMapper.ensureInitialized();
      CloudsDtoMapper.ensureInitialized();
      SysDtoMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'WeatherResponse';

  static MainDto _$main(WeatherResponse v) => v.main;
  static const Field<WeatherResponse, MainDto> _f$main = Field('main', _$main);
  static List<WeatherDto> _$weather(WeatherResponse v) => v.weather;
  static const Field<WeatherResponse, List<WeatherDto>> _f$weather = Field(
    'weather',
    _$weather,
  );
  static WindDto _$wind(WeatherResponse v) => v.wind;
  static const Field<WeatherResponse, WindDto> _f$wind = Field('wind', _$wind);
  static CloudsDto _$clouds(WeatherResponse v) => v.clouds;
  static const Field<WeatherResponse, CloudsDto> _f$clouds = Field(
    'clouds',
    _$clouds,
  );
  static SysDto _$sys(WeatherResponse v) => v.sys;
  static const Field<WeatherResponse, SysDto> _f$sys = Field('sys', _$sys);

  @override
  final MappableFields<WeatherResponse> fields = const {
    #main: _f$main,
    #weather: _f$weather,
    #wind: _f$wind,
    #clouds: _f$clouds,
    #sys: _f$sys,
  };

  static WeatherResponse _instantiate(DecodingData data) {
    return WeatherResponse(
      main: data.dec(_f$main),
      weather: data.dec(_f$weather),
      wind: data.dec(_f$wind),
      clouds: data.dec(_f$clouds),
      sys: data.dec(_f$sys),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static WeatherResponse fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<WeatherResponse>(map);
  }

  static WeatherResponse fromJson(String json) {
    return ensureInitialized().decodeJson<WeatherResponse>(json);
  }
}

mixin WeatherResponseMappable {}

class MainDtoMapper extends ClassMapperBase<MainDto> {
  MainDtoMapper._();

  static MainDtoMapper? _instance;
  static MainDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MainDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'MainDto';

  static double _$temp(MainDto v) => v.temp;
  static const Field<MainDto, double> _f$temp = Field('temp', _$temp);
  static double _$feelsLike(MainDto v) => v.feelsLike;
  static const Field<MainDto, double> _f$feelsLike = Field(
    'feelsLike',
    _$feelsLike,
    key: r'feels_like',
  );
  static double _$tempMin(MainDto v) => v.tempMin;
  static const Field<MainDto, double> _f$tempMin = Field(
    'tempMin',
    _$tempMin,
    key: r'temp_min',
  );
  static double _$tempMax(MainDto v) => v.tempMax;
  static const Field<MainDto, double> _f$tempMax = Field(
    'tempMax',
    _$tempMax,
    key: r'temp_max',
  );
  static int _$humidity(MainDto v) => v.humidity;
  static const Field<MainDto, int> _f$humidity = Field('humidity', _$humidity);

  @override
  final MappableFields<MainDto> fields = const {
    #temp: _f$temp,
    #feelsLike: _f$feelsLike,
    #tempMin: _f$tempMin,
    #tempMax: _f$tempMax,
    #humidity: _f$humidity,
  };

  static MainDto _instantiate(DecodingData data) {
    return MainDto(
      temp: data.dec(_f$temp),
      feelsLike: data.dec(_f$feelsLike),
      tempMin: data.dec(_f$tempMin),
      tempMax: data.dec(_f$tempMax),
      humidity: data.dec(_f$humidity),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static MainDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<MainDto>(map);
  }

  static MainDto fromJson(String json) {
    return ensureInitialized().decodeJson<MainDto>(json);
  }
}

mixin MainDtoMappable {}

class WeatherDtoMapper extends ClassMapperBase<WeatherDto> {
  WeatherDtoMapper._();

  static WeatherDtoMapper? _instance;
  static WeatherDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = WeatherDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'WeatherDto';

  static String _$main(WeatherDto v) => v.main;
  static const Field<WeatherDto, String> _f$main = Field('main', _$main);
  static String _$description(WeatherDto v) => v.description;
  static const Field<WeatherDto, String> _f$description = Field(
    'description',
    _$description,
  );

  @override
  final MappableFields<WeatherDto> fields = const {
    #main: _f$main,
    #description: _f$description,
  };

  static WeatherDto _instantiate(DecodingData data) {
    return WeatherDto(
      main: data.dec(_f$main),
      description: data.dec(_f$description),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static WeatherDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<WeatherDto>(map);
  }

  static WeatherDto fromJson(String json) {
    return ensureInitialized().decodeJson<WeatherDto>(json);
  }
}

mixin WeatherDtoMappable {}

class WindDtoMapper extends ClassMapperBase<WindDto> {
  WindDtoMapper._();

  static WindDtoMapper? _instance;
  static WindDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = WindDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'WindDto';

  static double _$speed(WindDto v) => v.speed;
  static const Field<WindDto, double> _f$speed = Field('speed', _$speed);

  @override
  final MappableFields<WindDto> fields = const {#speed: _f$speed};

  static WindDto _instantiate(DecodingData data) {
    return WindDto(speed: data.dec(_f$speed));
  }

  @override
  final Function instantiate = _instantiate;

  static WindDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<WindDto>(map);
  }

  static WindDto fromJson(String json) {
    return ensureInitialized().decodeJson<WindDto>(json);
  }
}

mixin WindDtoMappable {}

class CloudsDtoMapper extends ClassMapperBase<CloudsDto> {
  CloudsDtoMapper._();

  static CloudsDtoMapper? _instance;
  static CloudsDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CloudsDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CloudsDto';

  static int _$all(CloudsDto v) => v.all;
  static const Field<CloudsDto, int> _f$all = Field('all', _$all);

  @override
  final MappableFields<CloudsDto> fields = const {#all: _f$all};

  static CloudsDto _instantiate(DecodingData data) {
    return CloudsDto(all: data.dec(_f$all));
  }

  @override
  final Function instantiate = _instantiate;

  static CloudsDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CloudsDto>(map);
  }

  static CloudsDto fromJson(String json) {
    return ensureInitialized().decodeJson<CloudsDto>(json);
  }
}

mixin CloudsDtoMappable {}

class SysDtoMapper extends ClassMapperBase<SysDto> {
  SysDtoMapper._();

  static SysDtoMapper? _instance;
  static SysDtoMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SysDtoMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'SysDto';

  static String _$country(SysDto v) => v.country;
  static const Field<SysDto, String> _f$country = Field('country', _$country);

  @override
  final MappableFields<SysDto> fields = const {#country: _f$country};

  static SysDto _instantiate(DecodingData data) {
    return SysDto(country: data.dec(_f$country));
  }

  @override
  final Function instantiate = _instantiate;

  static SysDto fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SysDto>(map);
  }

  static SysDto fromJson(String json) {
    return ensureInitialized().decodeJson<SysDto>(json);
  }
}

mixin SysDtoMappable {}

