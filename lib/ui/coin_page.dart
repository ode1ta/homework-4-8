import 'package:flutter/material.dart';
import 'package:flutter_4_8/ui/bloc/coin_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class CoinPage extends StatefulWidget {
  const CoinPage({super.key});

  @override
  State<CoinPage> createState() => _CoinPageState();
}

class _CoinPageState extends State<CoinPage> {
  final CoinBloc _coinBloc = CoinBloc();
  @override
  void initState() {
    _coinBloc.add(GetCoinsEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Coin list',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white
      ),
      body: BlocBuilder<CoinBloc, CoinState>(
        bloc: _coinBloc,
        builder: (context, state) {
          if (state is LoadedCoinState) {
            return ListView.builder(
              itemCount: state.listCoins.length,
              itemBuilder: (context, index) {
                final coin = state.listCoins[index];

                return ListTile(
                  title: Text(coin.name),
                  
                  
                );
              },
            );
          }
          if (state is ErrorCoinState) {
            return Text(
              'Error',
              style: TextStyle(fontSize: 36, color: Colors.red),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}