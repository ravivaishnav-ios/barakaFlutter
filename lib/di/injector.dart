import 'package:barakaflutter/features/data/api.dart';
import 'package:barakaflutter/features/data/repository.dart';
import 'package:barakaflutter/features/domain/getportfolio.dart';
import 'package:barakaflutter/features/domain/portfolio_repository.dart';
import 'package:barakaflutter/features/uilayer/portfolio_bloc.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void init() {
  // Data layer
  sl.registerLazySingleton(() => PortfolioApi());
  sl.registerLazySingleton<PortfolioRepository>(
  () => PortfolioRepositoryImpl(sl()), 
  );

// Domain layer
sl.registerLazySingleton<GetPortfolio>(
  () => GetPortfolio(sl()), 
);

// UI layer
sl.registerFactory<PortfolioBloc>(
  () => PortfolioBloc(sl()), 
);
}
