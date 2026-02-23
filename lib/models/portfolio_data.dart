class PortfolioData {
  final double balance;
  final List<Stock> gainers;
  final List<Stock> losers;

  PortfolioData(this.balance, this.gainers, this.losers);

  static PortfolioData forIndex(int i) {
    if (i == 0) {
      return PortfolioData(
        12000,
        [Stock('NVDA', 2.3)],
        [Stock('TSLA', -1.2)],
      );
    } else if (i == 1) {
      return PortfolioData(
        11800,
        [Stock('AAPL', 4.1)],
        [Stock('META', -2.4)],
      );
    } else {
      return PortfolioData(
        13000,
        [Stock('NVDA', 9.4)],
        [Stock('INTC', -1.1)],
      );
    }
  }
}

class Stock {
  final String symbol;
  final double change;

  Stock(this.symbol, this.change);
}