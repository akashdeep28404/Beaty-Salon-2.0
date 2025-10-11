import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/booking.dart';
import '../models/pricing.dart';
import '../services/database_service.dart';

class ServiceBookingScreen extends StatefulWidget {
  const ServiceBookingScreen({Key? key}) : super(key: key);

  @override
  State<ServiceBookingScreen> createState() => _ServiceBookingScreenState();
}

class _ServiceBookingScreenState extends State<ServiceBookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _customerNameController = TextEditingController();
  final _customerAgeController = TextEditingController();
  final _promotionalCodeController = TextEditingController();

  // Service selections
  final Map<String, bool> _selectedServices = {
    'Haircut': false,
    'Hair Color': false,
    'Facial': false,
    'Manicure': false,
    'Pedicure': false,
  };

  // Product selections
  final Map<String, bool> _selectedProducts = {
    'Shampoo': false,
    'Conditioner': false,
    'Mask': false,
  };

  String _selectedServiceType = 'Normal';
  double _finalAmount = 0.0;
  Map<String, double> _billBreakdown = {};
  int _previousVisits = 0;

  final DatabaseService _databaseService = DatabaseService();

  @override
  void initState() {
    super.initState();
    _calculateBill();
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerAgeController.dispose();
    _promotionalCodeController.dispose();
    super.dispose();
  }

  void _calculateBill() async {
    List<String> selectedServices = _selectedServices.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    List<String> selectedProducts = _selectedProducts.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    // Get previous visits for the customer
    if (_customerNameController.text.isNotEmpty) {
      _previousVisits = await _databaseService.getPreviousVisitsByCustomer(_customerNameController.text);
    }

    _billBreakdown = PricingConfig.getBillBreakdown(
      services: selectedServices,
      products: selectedProducts,
      serviceType: _selectedServiceType,
      previousVisits: _previousVisits,
      promotionalCode: _promotionalCodeController.text,
    );

    setState(() {
      _finalAmount = _billBreakdown['finalAmount'] ?? 0.0;
    });
  }

  Future<void> _saveBooking() async {
    if (!_formKey.currentState!.validate()) return;

    List<String> selectedServices = _selectedServices.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    List<String> selectedProducts = _selectedProducts.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    if (selectedServices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one service')),
      );
      return;
    }

    final booking = Booking(
      customerName: _customerNameController.text,
      customerAge: int.parse(_customerAgeController.text),
      services: selectedServices,
      products: selectedProducts,
      serviceType: _selectedServiceType,
      promotionalCode: _promotionalCodeController.text.isEmpty 
          ? null 
          : _promotionalCodeController.text,
      finalAmount: _finalAmount,
      dateOfVisit: DateTime.now(),
      previousVisits: _previousVisits,
    );

    try {
      await _databaseService.insertBooking(booking);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      _resetForm();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving booking: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _resetForm() {
    _customerNameController.clear();
    _customerAgeController.clear();
    _promotionalCodeController.clear();
    
    setState(() {
      _selectedServices.updateAll((key, value) => false);
      _selectedProducts.updateAll((key, value) => false);
      _selectedServiceType = 'Normal';
      _finalAmount = 0.0;
      _billBreakdown = {};
      _previousVisits = 0;
    });
    
    _calculateBill();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Booking'),
        backgroundColor: Colors.pink[100],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Customer Information Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Customer Information',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _customerNameController,
                        decoration: const InputDecoration(
                          labelText: 'Customer Name',
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter customer name';
                          }
                          return null;
                        },
                        onChanged: (value) => _calculateBill(),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _customerAgeController,
                        decoration: const InputDecoration(
                          labelText: 'Customer Age',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter customer age';
                          }
                          int? age = int.tryParse(value);
                          if (age == null || age <= 0 || age > 120) {
                            return 'Please enter a valid age';
                          }
                          return null;
                        },
                      ),
                      if (_previousVisits > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Text(
                            'Previous visits: $_previousVisits',
                            style: TextStyle(
                              color: Colors.green[600],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Services Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Services Selected',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      ..._selectedServices.entries.map(
                        (entry) => CheckboxListTile(
                          title: Text('${entry.key} (₹${PricingConfig.servicePrices[entry.key]?.toStringAsFixed(0)})'),
                          value: entry.value,
                          onChanged: (value) {
                            setState(() {
                              _selectedServices[entry.key] = value!;
                            });
                            _calculateBill();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Products Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Products Used (Optional)',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      ..._selectedProducts.entries.map(
                        (entry) => CheckboxListTile(
                          title: Text('${entry.key} (₹${PricingConfig.productPrices[entry.key]?.toStringAsFixed(0)})'),
                          value: entry.value,
                          onChanged: (value) {
                            setState(() {
                              _selectedProducts[entry.key] = value!;
                            });
                            _calculateBill();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Service Type Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Service Type',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      Column(
                        children: [
                          RadioListTile<String>(
                            title: const Text('Normal'),
                            value: 'Normal',
                            groupValue: _selectedServiceType,
                            onChanged: (value) {
                              setState(() {
                                _selectedServiceType = value!;
                              });
                              _calculateBill();
                            },
                          ),
                          RadioListTile<String>(
                            title: const Text('Urgent (+15%)'),
                            value: 'Urgent',
                            groupValue: _selectedServiceType,
                            onChanged: (value) {
                              setState(() {
                                _selectedServiceType = value!;
                              });
                              _calculateBill();
                            },
                          ),
                          RadioListTile<String>(
                            title: const Text('Premium (+25%)'),
                            value: 'Premium',
                            groupValue: _selectedServiceType,
                            onChanged: (value) {
                              setState(() {
                                _selectedServiceType = value!;
                              });
                              _calculateBill();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Promotional Code
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Promotional Code',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _promotionalCodeController,
                        decoration: const InputDecoration(
                          labelText: 'Enter promotional code (e.g., BEAUTY10)',
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (value) => _calculateBill(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Bill Calculation Display
              if (_billBreakdown.isNotEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Billing Calculation',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        _buildBillRow('Base Total:', _billBreakdown['baseTotal']!),
                        if (_billBreakdown['loyaltyDiscountAmount']! > 0)
                          _buildBillRow('Loyalty Discount:', -_billBreakdown['loyaltyDiscountAmount']!, isDiscount: true),
                        if (_billBreakdown['promotionalDiscountAmount']! > 0)
                          _buildBillRow('Promotional Discount:', -_billBreakdown['promotionalDiscountAmount']!, isDiscount: true),
                        if (_billBreakdown['surchargeAmount']! > 0)
                          _buildBillRow('Service Type Surcharge:', _billBreakdown['surchargeAmount']!, isSurcharge: true),
                        _buildBillRow('GST (18%):', _billBreakdown['gstAmount']!),
                        const Divider(thickness: 2),
                        _buildBillRow('Final Amount:', _billBreakdown['finalAmount']!, isFinal: true),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 24),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _saveBooking,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink[100],
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Save Booking',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _resetForm,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: const Text(
                        'Reset Form',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBillRow(String label, double amount, {bool isDiscount = false, bool isSurcharge = false, bool isFinal = false}) {
    Color color = Colors.black;
    FontWeight fontWeight = FontWeight.normal;

    if (isDiscount) {
      color = Colors.green;
    } else if (isSurcharge) {
      color = Colors.orange;
    } else if (isFinal) {
      color = Colors.purple;
      fontWeight = FontWeight.bold;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontWeight: fontWeight),
          ),
          Text(
            '₹${amount.toStringAsFixed(2)}',
            style: TextStyle(
              color: color,
              fontWeight: fontWeight,
              fontSize: isFinal ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}