import 'dart:async';
import 'package:barakaflutter/features/domain/entities.dart';
import 'package:barakaflutter/features/domain/getportfolio.dart';
import 'package:barakaflutter/features/uilayer/livedata.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class PortfolioEvent {}
class LoadPortfolio extends PortfolioEvent {}

// States
abstract class PortfolioState extends Equatable {
  const PortfolioState();

  @override
  List<Object?> get props => [];
}
class PortfolioInitial extends PortfolioState {}
class PortfolioLoading extends PortfolioState {}
class PortfolioLoaded extends PortfolioState {
  final Portfolio portfolio;
  const PortfolioLoaded(this.portfolio);
  @override
  List<Object?> get props => [portfolio];
}
class PortfolioError extends PortfolioState {
  final String message;
 const PortfolioError(this.message);
 @override
  List<Object?> get props => [message];
}

// Bloc
class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  final GetPortfolio getPortfolio;
  late LivePriceService liveService;
  StreamSubscription<Portfolio>? _subscription;

  PortfolioBloc(this.getPortfolio) : super(PortfolioInitial()) {
    on<LoadPortfolio>(_onLoadPortfolio);
  }

  // Event handler
  Future<void> _onLoadPortfolio(
      LoadPortfolio event, Emitter<PortfolioState> emit) async {
    emit(PortfolioLoading());
    try {
      final data = await getPortfolio();

      // Start live price service
      liveService = LivePriceService(data.positions);
       liveService.start();
//emit(PortfolioLoaded(data));
      // Subscribe to live price updates
      // _subscription = liveService.portfolioStream.listen((updatedPortfolio) {
      //   emit(PortfolioLoaded(updatedPortfolio));
      // });
      await emit.forEach<Portfolio>(
      liveService.portfolioStream,
      onData: (updatedPortfolio) => PortfolioLoaded(updatedPortfolio),
      onError: (error, stackTrace) => PortfolioError(error.toString()),
    );
    } catch (e) {
      emit(PortfolioError(e.toString()));
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    liveService.stop();
    return super.close();
  }
}
