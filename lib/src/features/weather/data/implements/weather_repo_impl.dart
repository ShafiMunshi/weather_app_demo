// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:weather_app_clean_arch/src/core/error/exceptions.dart';
import 'package:weather_app_clean_arch/src/core/error/failure.dart';
import 'package:weather_app_clean_arch/src/features/weather/data/mappers/weather_mapper.dart';
import 'package:weather_app_clean_arch/src/features/weather/domain/entities/weather_entity.dart';

import '../../domain/repositories/weather_repo.dart';
import '../sources/sources.dart';

class WeatherRepositoryImp implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  
  final InternetConnection network;
  WeatherRepositoryImp({
    required this.remoteDataSource,
    required this.network,
  });

  @override
  Future<Either<Failure, WeatherEntity>> getWeather({
    required String lon,
    required String lat,
  }) async {
    try {
      final isConnected = await network.hasInternetAccess;
      if (!isConnected) return Left(NetworkFailure());
      final result = await remoteDataSource.fetchWeather(lat: lat, lon: lon);
      return Right(result.toEntity());
    } on ServerExceptions {
      return Left(ServerFailure());
    } on SocketException {
      return Left(NetworkFailure());
    }
  }

  
}
