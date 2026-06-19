import 'package:dio/dio.dart';
import 'package:flutter_4_8/data/models/coin_models.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';

class CoinApiService {
  final Dio _dio = Dio();

  Future<List<CoinModel>> getCoins() async {
  _dio.interceptors.add(TalkerDioLogger());

  final Response response =
      await _dio.get('https://api.coinlore.net/api/assets/');

  final List coins = response.data['data'];

  return coins.map((e) => CoinModel.fromJson(e)).toList();
}
}