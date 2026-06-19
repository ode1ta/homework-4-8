class CoinModel {
  CoinModel({
    required this.id,
    required this.name,
    required this.symbol,
    required this.nameid,
    required this.rank,
  });

  final String id;
  final String name;
  final String symbol;
  final String nameid;
  final int rank;

  factory CoinModel.fromJson(Map<String, dynamic> json) {
    return CoinModel(
      id: json['id'],
      name: json['name'],
      symbol: json['symbol'],
      nameid: json['nameid'],
      rank: json['rank'],
    );
  }
}