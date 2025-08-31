import 'package:barakaflutter/features/uilayer/portfolio_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PortfolioPage extends StatelessWidget {
  final VoidCallback onLanguageChange;
  final Locale locale;
  const PortfolioPage({super.key,required this.onLanguageChange,
    required this.locale,});
 

  Color _pnlColor(double value) {
    if (value > 0) return Colors.green;
    if (value < 0) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
        String lang = locale.languageCode;

    return Directionality(
      textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(child:
      BlocBuilder<PortfolioBloc, PortfolioState>(
        builder: (context, state) {
          if (state is PortfolioLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PortfolioLoaded) {
            final portfolio = state.portfolio;

            return Column(
              children: [
                // ===== Header Section =====
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [const Color.fromARGB(255, 231, 252, 254), const Color.fromARGB(255, 231, 252, 254)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User row (Name + Language)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.black,
                                child: Icon(Icons.person, color: Colors.cyan),
                              ),
                              SizedBox(width: 8),
                              Text(locale.languageCode == 'ar' ? "جون دو" : "Jone Doe",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                         ElevatedButton(
  onPressed: onLanguageChange, // just switch language
  child: Text(
    locale.languageCode == 'en' ? "AR" : "EN",
    style: const TextStyle(
      color: Colors.black,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  ),
)
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Balance row (Net Value + PnL)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                portfolio.balance.netValue.toStringAsFixed(2),
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold),
                              ),
                               Text(locale.languageCode == 'ar' ? "صافي القيمة" : "Net Value",
                                  style: TextStyle(
                                      color: Colors.black12, fontSize: 14)),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "${portfolio.balance.pnl.toStringAsFixed(2)} "
                                "(${portfolio.balance.pnlPercentage.toStringAsFixed(2)}%)",
                                style: TextStyle(
                                  color: _pnlColor(portfolio.balance.pnl),
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Text("PnL (PnL %)",
                                  style: TextStyle(
                                      color: Colors.black12, fontSize: 14)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ===== Positions List =====
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: portfolio.positions.length,
                    itemBuilder: (context, index) {
                      final p = portfolio.positions[index];

                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 2,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // Left side (instrument info)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.instrument.ticker,
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    "${p.instrument.currency} ${p.instrument.lastTradedPrice.toStringAsFixed(2)}",
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    p.instrument.name,
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  Text(
                                    p.instrument.exchange,
                                    style: const TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),

                              // Right side (financials)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "${p.pnl.toStringAsFixed(2)} "
                                    "(${p.pnlPercentage.toStringAsFixed(2)}%)",
                                    style: TextStyle(
                                      color: _pnlColor(p.pnl),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "${p.quantity} x ${p.averagePrice.toStringAsFixed(2)} = ${p.cost.toStringAsFixed(2)}",
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  Text(
                                    p.marketValue.toStringAsFixed(2),
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else if (state is PortfolioError) {
            return Center(child: Text("Error: ${state.message}"));
          }

          return const Center(child: Text("Press the button to load data"));
        },
      )),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PortfolioBloc>().add(LoadPortfolio());
        },
        child: const Icon(Icons.refresh),
      ),
    ),
    );
  }
}
