class PricingConfig {
  // Service prices
  static const Map<String, double> servicePrices = {
    'Haircut': 500.0,
    'Hair Color': 1500.0,
    'Facial': 1000.0,
    'Manicure': 700.0,
    'Pedicure': 800.0,
  };

  // Product prices
  static const Map<String, double> productPrices = {
    'Shampoo': 300.0,
    'Conditioner': 350.0,
    'Mask': 400.0,
  };

  // Service types and their surcharge percentages
  static const Map<String, double> serviceTypeSurcharges = {
    'Normal': 0.0,
    'Urgent': 0.15, // 15%
    'Premium': 0.25, // 25%
  };

  // Loyalty discount thresholds
  static const Map<int, double> loyaltyDiscounts = {
    3: 0.10, // 10% for >= 3 visits
    5: 0.20, // 20% for >= 5 visits
  };

  // Promotional codes
  static const Map<String, double> promotionalCodes = {
    'BEAUTY10': 0.10, // 10% discount
  };

  // GST percentage
  static const double gstPercentage = 0.18; // 18%

  /// Calculate total base cost for selected services and products
  static double calculateBaseCost(List<String> services, List<String> products) {
    double serviceCost = 0.0;
    double productCost = 0.0;

    for (String service in services) {
      serviceCost += servicePrices[service] ?? 0.0;
    }

    for (String product in products) {
      productCost += productPrices[product] ?? 0.0;
    }

    return serviceCost + productCost;
  }

  /// Calculate loyalty discount based on previous visits
  static double calculateLoyaltyDiscount(int previousVisits) {
    if (previousVisits >= 5) {
      return loyaltyDiscounts[5]!;
    } else if (previousVisits >= 3) {
      return loyaltyDiscounts[3]!;
    }
    return 0.0;
  }

  /// Calculate service type surcharge
  static double calculateServiceTypeSurcharge(String serviceType) {
    return serviceTypeSurcharges[serviceType] ?? 0.0;
  }

  /// Calculate promotional code discount
  static double calculatePromotionalDiscount(String? promoCode) {
    if (promoCode == null || promoCode.isEmpty) return 0.0;
    return promotionalCodes[promoCode.toUpperCase()] ?? 0.0;
  }

  /// Calculate final bill amount with all discounts and charges
  static double calculateFinalAmount({
    required List<String> services,
    required List<String> products,
    required String serviceType,
    required int previousVisits,
    String? promotionalCode,
  }) {
    // Step 1: Base Total
    double baseTotal = calculateBaseCost(services, products);

    // Step 2: Apply Loyalty Discount
    double loyaltyDiscountRate = calculateLoyaltyDiscount(previousVisits);
    double totalAfterLoyaltyDiscount = baseTotal * (1 - loyaltyDiscountRate);

    // Step 3: Apply Promotional Code Discount (after loyalty discount)
    double promoDiscountRate = calculatePromotionalDiscount(promotionalCode);
    double totalAfterPromotionalDiscount = totalAfterLoyaltyDiscount * (1 - promoDiscountRate);

    // Step 4: Apply Service Type Surcharge
    double surchargeRate = calculateServiceTypeSurcharge(serviceType);
    double totalAfterSurcharge = totalAfterPromotionalDiscount * (1 + surchargeRate);

    // Step 5: Add GST
    double finalAmount = totalAfterSurcharge * (1 + gstPercentage);

    return finalAmount;
  }

  /// Get breakdown of the bill calculation
  static Map<String, double> getBillBreakdown({
    required List<String> services,
    required List<String> products,
    required String serviceType,
    required int previousVisits,
    String? promotionalCode,
  }) {
    double baseTotal = calculateBaseCost(services, products);
    double loyaltyDiscountRate = calculateLoyaltyDiscount(previousVisits);
    double loyaltyDiscountAmount = baseTotal * loyaltyDiscountRate;
    double totalAfterLoyaltyDiscount = baseTotal - loyaltyDiscountAmount;

    double promoDiscountRate = calculatePromotionalDiscount(promotionalCode);
    double promoDiscountAmount = totalAfterLoyaltyDiscount * promoDiscountRate;
    double totalAfterPromotionalDiscount = totalAfterLoyaltyDiscount - promoDiscountAmount;

    double surchargeRate = calculateServiceTypeSurcharge(serviceType);
    double surchargeAmount = totalAfterPromotionalDiscount * surchargeRate;
    double totalAfterSurcharge = totalAfterPromotionalDiscount + surchargeAmount;

    double gstAmount = totalAfterSurcharge * gstPercentage;
    double finalAmount = totalAfterSurcharge + gstAmount;

    return {
      'baseTotal': baseTotal,
      'loyaltyDiscountAmount': loyaltyDiscountAmount,
      'promotionalDiscountAmount': promoDiscountAmount,
      'surchargeAmount': surchargeAmount,
      'gstAmount': gstAmount,
      'finalAmount': finalAmount,
    };
  }
}