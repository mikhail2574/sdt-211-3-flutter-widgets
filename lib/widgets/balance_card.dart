import 'package:flutter/material.dart';
import '../models/portfolio_data.dart';

class BalanceCard extends StatelessWidget {
  final PortfolioData data;

  const BalanceCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          children: [
            const Text('Total Balance'),
            const SizedBox(height: 8),
            Text(
              '€${data.balance}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}