class Crypto {
  String? id;
  String? name;
  String? symbol;
  double? changePercent24Hr;
  double? priceUsd;
  double? marketCapUsd;
  int? rank;

  Crypto(
    this.id,
    this.name,
    this.symbol,
    this.changePercent24Hr,
    this.priceUsd,
    this.marketCapUsd,
    this.rank,
  );

  factory Crypto.fromJson(Map<String, dynamic> json) {
    return Crypto(
      json['id'],
      json['name'], // Assuming 'name' is a string in the JSON response
      json['symbol'], // Assuming 'symbol' is a string in the JSON response
      double.parse(
        json['changePercent24Hr'],
      ), // Assuming 'changePercent24Hr' is a double in the JSON response
      double.parse(
        json['priceUsd'],
      ), // Assuming 'priceUsd' is a double in the JSON response
      double.parse(
        json['marketCapUsd'],
      ), // Assuming 'marketCapUsd' is a double in the JSON response
      int.parse(
        json['rank'],
      ), // Assuming 'rank' is an integer in the JSON response
    );
  }
}
