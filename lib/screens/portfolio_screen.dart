import 'package:flutter/material.dart';
import '../widgets/balance_card.dart';
import '../widgets/stocks_card.dart';
import '../widgets/period_chip.dart';
import '../models/portfolio_data.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final data = PortfolioData.forIndex(selectedIndex);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Portfolio'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.asset('assets/images/finanzfluss.png'),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PeriodChip(label: 'Day', selected: selectedIndex == 0, onTap: () => setState(() => selectedIndex = 0)),
                PeriodChip(label: 'Week', selected: selectedIndex == 1, onTap: () => setState(() => selectedIndex = 1)),
                PeriodChip(label: 'Month', selected: selectedIndex == 2, onTap: () => setState(() => selectedIndex = 2)),
              ],
            ),

            const SizedBox(height: 16),
            BalanceCard(data: data),
            const SizedBox(height: 16),
            StocksCard(title: 'Top Gainers', stocks: data.gainers),
            StocksCard(title: 'Top Losers', stocks: data.losers),
          ],
        ),
      ),
    );
  }
}