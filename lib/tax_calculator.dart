class TaxCalculator {
  // IGV = 18%
  static const double igvRate = 0.18;

  double calculateIGV(List<double> prices) {
    double totalIgv = 0;

    for (var price in prices) {
      totalIgv += price * igvRate;
    }

    return totalIgv;
  }

  double calculateTotalWithIGV(List<double> prices) {
    double subtotal = 0;

    for (var price in prices) {
      subtotal += price;
    }

    return subtotal + calculateIGV(prices);
  }
}
