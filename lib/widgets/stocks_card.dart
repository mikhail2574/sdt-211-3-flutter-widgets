import 'package:flutter/material.dart';
import '../models/portfolio_data.dart';

class StocksCard extends StatelessWidget {
  final String title;
  final List<Stock> stocks;

  const StocksCard({super.key, required this.title, required this.stocks});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: stocks.map((s) {
            return Chip(
              avatar: CircleAvatar(child: Text(s.symbol[0])),
              label: Text('${s.symbol} ${s.change}%'),
            );
          }).toList(),
        ),
      ],
    );
  }
}