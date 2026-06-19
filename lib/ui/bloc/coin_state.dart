part of 'coin_bloc.dart';



sealed class CoinState extends Equatable {
  const CoinState();

  @override
  List<Object> get props => [];
}

final class CoinInitial extends CoinState {}

final class LoadedCoinState extends CoinState {
  LoadedCoinState({required this.listCoins});

  final List<CoinModel> listCoins;
}

final class LoadingCoinState extends CoinState {}

final class ErrorCoinState extends CoinState {}