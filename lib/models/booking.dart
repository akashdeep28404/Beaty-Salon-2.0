class Booking {
  final int? id;
  final String customerName;
  final int customerAge;
  final List<String> services;
  final List<String> products;
  final String serviceType; // Normal, Urgent, Premium
  final String? promotionalCode;
  final double finalAmount;
  final DateTime dateOfVisit;
  final int previousVisits;

  Booking({
    this.id,
    required this.customerName,
    required this.customerAge,
    required this.services,
    required this.products,
    required this.serviceType,
    this.promotionalCode,
    required this.finalAmount,
    required this.dateOfVisit,
    required this.previousVisits,
  });

  // Convert Booking to Map for database storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerName': customerName,
      'customerAge': customerAge,
      'services': services.join(','), // Store as comma-separated string
      'products': products.join(','), // Store as comma-separated string
      'serviceType': serviceType,
      'promotionalCode': promotionalCode,
      'finalAmount': finalAmount,
      'dateOfVisit': dateOfVisit.millisecondsSinceEpoch,
      'previousVisits': previousVisits,
    };
  }

  // Create Booking from Map (from database)
  static Booking fromMap(Map<String, dynamic> map) {
    return Booking(
      id: map['id'],
      customerName: map['customerName'] ?? '',
      customerAge: map['customerAge'] ?? 0,
      services: map['services'] != null && map['services'].toString().isNotEmpty
          ? map['services'].toString().split(',')
          : [],
      products: map['products'] != null && map['products'].toString().isNotEmpty
          ? map['products'].toString().split(',')
          : [],
      serviceType: map['serviceType'] ?? 'Normal',
      promotionalCode: map['promotionalCode'],
      finalAmount: map['finalAmount']?.toDouble() ?? 0.0,
      dateOfVisit: DateTime.fromMillisecondsSinceEpoch(map['dateOfVisit'] ?? 0),
      previousVisits: map['previousVisits'] ?? 0,
    );
  }

  // Copy with method for creating modified instances
  Booking copyWith({
    int? id,
    String? customerName,
    int? customerAge,
    List<String>? services,
    List<String>? products,
    String? serviceType,
    String? promotionalCode,
    double? finalAmount,
    DateTime? dateOfVisit,
    int? previousVisits,
  }) {
    return Booking(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerAge: customerAge ?? this.customerAge,
      services: services ?? this.services,
      products: products ?? this.products,
      serviceType: serviceType ?? this.serviceType,
      promotionalCode: promotionalCode ?? this.promotionalCode,
      finalAmount: finalAmount ?? this.finalAmount,
      dateOfVisit: dateOfVisit ?? this.dateOfVisit,
      previousVisits: previousVisits ?? this.previousVisits,
    );
  }

  @override
  String toString() {
    return 'Booking{id: $id, customerName: $customerName, customerAge: $customerAge, services: $services, products: $products, serviceType: $serviceType, promotionalCode: $promotionalCode, finalAmount: $finalAmount, dateOfVisit: $dateOfVisit, previousVisits: $previousVisits}';
  }
}