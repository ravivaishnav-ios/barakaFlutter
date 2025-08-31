import 'dart:convert';
import 'package:barakaflutter/features/domain/entities.dart';
import 'package:http/http.dart' as http;

class PortfolioApi {
  static const url = "https://dummyjson.com/c/60b7-70a6-4ee3-bae8";
  
  Future<Portfolio> fetchPortfolio() async {
    final res = await http.get(Uri.parse(url));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
   // Use JsonEncoder with indentation to pretty-print
   // final pretty = const JsonEncoder.withIndent('  ').convert(data);

      final balance = Balance(
        netValue: (data["portfolio"]["balance"]["netValue"] ?? 0).toDouble(),
        pnl: (data["portfolio"]["balance"]["pnl"] ?? 0).toDouble(),
        pnlPercentage: (data["portfolio"]["balance"]["pnlPercentage"] ?? 0).toDouble(),
      );

      final positions = (data["portfolio"]["positions"] as List).map((p) {
  final inst = Instrument(
    ticker: p["instrument"]["ticker"] ?? "",
    name: p["instrument"]["name"] ?? "",
    exchange: p["instrument"]["exchange"] ?? "",
    currency: p["instrument"]["currency"] ?? "",
    lastTradedPrice: (p["instrument"]["lastTradedPrice"] ?? 0).toDouble(),
  );
  return Position(
    instrument: inst,
    quantity: (p["quantity"] ?? 0).toDouble(),
    cost: (p["cost"] ?? 0).toDouble(),
    pnl: (p["pnl"] ?? 0).toDouble(),
    marketValue: (p["marketValue"] ?? 0).toDouble(),
    pnlPercentage: (p["pnlPercentage"] ?? 0).toDouble(),
    averagePrice: (p["averagePrice"] ?? 0).toDouble(),

  );
}).toList();

      return Portfolio(balance: balance, positions: positions);
    } else {
      throw Exception("Failed to load portfolio");
    }
  }
}