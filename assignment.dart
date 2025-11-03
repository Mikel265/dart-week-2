void main() {
  // Sample cart items (prices)
  List<double> itemPrices = [25.99, 15.50, 8.99, 45.00, 12.75, 5.99, 30.25];
  double taxRate = 0.08; // 8% tax
  int numberOfItems = itemPrices.length;

  print('Original Cart Items:');
  itemPrices.forEach((price) => print('\$${price.toStringAsFixed(2)}'));

  // Step 1: Filter out items under $10 using an anonymous function
  var filteredPrices = itemPrices.where((price) => price >= 10).toList();
  print('\nFiltered Items (items under \$10 removed):');
  filteredPrices.forEach((price) => print('\$${price.toStringAsFixed(2)}'));

  // Step 2: Apply discount using higher-order function
  var discountedPrices = applyDiscount(filteredPrices, (price) => price * 0.9); // 10% discount
  print('\nDiscounted Prices (10% off):');
  discountedPrices.forEach((price) => print('\$${price.toStringAsFixed(2)}'));

  // Step 3: Calculate total with tax
  double totalWithTax = calculateTotal(discountedPrices, taxRate: taxRate);
  print('\nSubtotal: \$${calculateTotal(discountedPrices).toStringAsFixed(2)}');
  print('Total with ${taxRate * 100}% tax: \$${totalWithTax.toStringAsFixed(2)}');

  // Step 4: Apply factorial discount
  int factorialDiscountPercent = calculateFactorialDiscount(numberOfItems);
  double finalPrice = totalWithTax * (1 - factorialDiscountPercent / 100);
  
  print('\nSpecial Factorial Discount: ${factorialDiscountPercent}%');
  print('Final Price: \$${finalPrice.toStringAsFixed(2)}');
}

// Standard function with optional parameter for tax calculation
double calculateTotal(List<double> prices, {double taxRate = 0}) {
  double subtotal = prices.reduce((sum, price) => sum + price);
  return subtotal * (1 + taxRate);
}

// Higher-order function that applies a discount function to each price
List<double> applyDiscount(List<double> prices, Function(double) discountFunction) {
  return prices.map(discountFunction).toList();
}

// Recursive function to calculate factorial discount
int calculateFactorialDiscount(int n) {
  // Base cases
  if (n <= 0) return 0;
  if (n == 1) return 1;
  
  // Recursive case with modulo to keep discount reasonable
  return (calculateFactorial(n) % 50); // Cap discount at 50%
}

// Helper recursive function to calculate factorial
int calculateFactorial(int n) {
  // Base cases
  if (n <= 0) return 1;
  if (n == 1) return 1;
  
  // Recursive case
  return n * calculateFactorial(n - 1);
}