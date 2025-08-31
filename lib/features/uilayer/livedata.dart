import 'dart:async';
import 'dart:math';

import 'package:barakaflutter/features/domain/entities.dart';

class LivePriceService {
  final List<Position> positions;
  final _controller = StreamController<Portfolio>.broadcast();
  final _random = Random();

  late Timer _timer;

  LivePriceService(this.positions);

  Stream<Portfolio> get portfolioStream => _controller.stream;

  void start() {
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      _updatePrices();
    });
  }

  void stop() {
    _timer.cancel();
    _controller.close();
  }
void _updatePrices() {
  double totalCost = 0;
  double totalMarketValue = 0;

  final updatedPositions = positions.map((p) {
    // random ±10% change
    double changePercent = (_random.nextDouble() * 0.2) - 0.1;
    double newPrice = p.instrument.lastTradedPrice * (1 + changePercent);

    final updatedInstrument =
        p.instrument.copyWith(lastTradedPrice: newPrice);

    // recalc
    final marketValue = p.quantity * newPrice;
    final pnl = marketValue - p.cost;
    final pnlPercentage = p.cost != 0 ? (p.pnl * 100 / p.cost) : 0.0;

    totalCost += p.cost;
    totalMarketValue += marketValue;

    return p.copyWith(
      instrument: updatedInstrument,
      marketValue: marketValue,
      pnl: pnl,
      pnlPercentage: pnlPercentage,
    );
  }).toList();

  final totalPnl = totalMarketValue - totalCost;
  final totalPnlPercentage =
      totalCost != 0 ? (totalPnl * 100 / totalCost) : 0.0;

  _controller.add(
    Portfolio(
      balance: Balance(
        netValue: totalMarketValue,
        pnl: totalPnl,
        pnlPercentage: totalPnlPercentage,
      ),
      positions: updatedPositions,
    ),
  );
}
}
