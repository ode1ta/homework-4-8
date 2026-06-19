import 'package:bloc/bloc.dart';
import 'package:flutter_4_8/data/models/coin_models.dart';
import 'package:flutter_4_8/data/service/api_coin.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:equatable/equatable.dart';


part 'coin_event.dart';
part 'coin_state.dart';

class CoinBloc extends Bloc<CoinEvent, CoinState> {
  final CoinApiService apiService = CoinApiService();
  CoinBloc() : super(CoinInitial()) {
    on<CoinEvent>((event, emit) async {
      try {
        emit(LoadingCoinState());
        final coins = await apiService.getCoins();
        emit(LoadedCoinState(listCoins: coins));
      } catch (error, stackTrace) {
        Talker().handle(error, stackTrace);
        emit(ErrorCoinState());
      }
    });
  }
}