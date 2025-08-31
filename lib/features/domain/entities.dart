import 'package:equatable/equatable.dart';

class Balance extends Equatable{
  final double netValue;
  final double pnl;
  final double pnlPercentage;

  const Balance({
    required this.netValue,
    required this.pnl,
    required this.pnlPercentage,
  });

  @override
  List<Object?> get props => [netValue, pnl, pnlPercentage];
}

class Instrument extends Equatable{
  final String ticker;
  final String name;
  final String exchange;
  final String currency;
  final double lastTradedPrice;

  const Instrument({
    required this.ticker,
    required this.name,
    required this.exchange,
    required this.currency,
    required this.lastTradedPrice,
  });

  Instrument copyWith({double? lastTradedPrice}) {
    return Instrument(
      ticker: ticker,
      name: name,
      exchange: exchange,
      currency: currency,
      lastTradedPrice: lastTradedPrice ?? this.lastTradedPrice,
    );
  }

  @override
  List<Object?> get props => [ticker, name, exchange, currency, lastTradedPrice];

}

class Position extends Equatable{
 final Instrument instrument;
 final double quantity;
 final double averagePrice;
 final double cost;
 final double marketValue;
 final double pnl;
 final double pnlPercentage;

 const Position({
    required this.instrument,
    required this.quantity,
    required this.averagePrice,
    required this.cost,
    required this.marketValue,
    required this.pnl,
    required this.pnlPercentage,
  });

   Position copyWith({
    Instrument? instrument,
    double? quantity,
    double? averagePrice,
    double? cost,
    double? marketValue,
    double? pnl,
    double? pnlPercentage,
  }) {
    return Position(
      instrument: instrument ?? this.instrument,
      quantity: quantity ?? this.quantity,
      averagePrice: averagePrice ?? this.averagePrice,
      cost: cost ?? this.cost,
      marketValue: marketValue ?? this.marketValue,
      pnl: pnl ?? this.pnl,
      pnlPercentage: pnlPercentage ?? this.pnlPercentage,
    );
  }

  @override
  List<Object?> get props =>
      [instrument, quantity, averagePrice, cost, marketValue, pnl, pnlPercentage];

}

class Portfolio extends Equatable {
  final Balance balance;
  final List<Position> positions;

  const Portfolio({
    required this.balance,
    required this.positions,
  });
  @override
  List<Object?> get props => [balance, positions];
}
