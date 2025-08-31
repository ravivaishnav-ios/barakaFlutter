import 'package:barakaflutter/features/data/api.dart';
import 'package:barakaflutter/features/domain/entities.dart';
import 'package:barakaflutter/features/domain/portfolio_repository.dart';


class PortfolioRepositoryImpl implements PortfolioRepository {
  final PortfolioApi api;
  PortfolioRepositoryImpl(this.api);

  @override
  Future<Portfolio> getPortfolio() => api.fetchPortfolio();
}