import 'package:barakaflutter/features/domain/entities.dart';
import 'package:barakaflutter/features/domain/portfolio_repository.dart';


class GetPortfolio {
  final PortfolioRepository repo;
  GetPortfolio(this.repo);

  Future<Portfolio> call() => repo.getPortfolio();
}