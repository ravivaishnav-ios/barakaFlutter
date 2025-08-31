
import 'package:barakaflutter/features/domain/entities.dart';

abstract class PortfolioRepository {
  Future<Portfolio> getPortfolio();
}