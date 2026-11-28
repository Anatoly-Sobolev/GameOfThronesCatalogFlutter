import 'package:dio/dio.dart';

Dio createDioClient() => Dio(
  BaseOptions(
    baseUrl: 'https://anapioficeandfire.com/api/',
    connectTimeout: const Duration(seconds: 12),
    receiveTimeout: const Duration(seconds: 15),
  ),
);
