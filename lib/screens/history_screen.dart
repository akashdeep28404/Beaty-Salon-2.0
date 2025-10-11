import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/booking.dart';
import '../services/database_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final DatabaseService _databaseService = DatabaseService();
  List<Booking> _bookings = [];
  List<Booking> _filteredBookings = [];
  bool _isLoading = true;
  
  // Filter states
  bool _showPremiumUrgentOnly = false;
  bool _showBillsOver2000 = false;

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  Future<void> _loadBookings() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final bookings = await _databaseService.getAllBookings();
      setState(() {
        _bookings = bookings;
        _applyFilters();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error loading bookings: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _applyFilters() {
    List<Booking> filtered = List.from(_bookings);

    // Apply Premium/Urgent filter
    if (_showPremiumUrgentOnly) {
      filtered = filtered.where((booking) => 
        booking.serviceType == 'Premium' || booking.serviceType == 'Urgent'
      ).toList();
    }

    // Apply minimum amount filter
    if (_showBillsOver2000) {
      filtered = filtered.where((booking) => 
        booking.finalAmount > 2000
      ).toList();
    }

    setState(() {
      _filteredBookings = filtered;
    });
  }

  void _togglePremiumUrgentFilter() {
    setState(() {
      _showPremiumUrgentOnly = !_showPremiumUrgentOnly;
    });
    _applyFilters();
  }

  void _toggleAmountFilter() {
    setState(() {
      _showBillsOver2000 = !_showBillsOver2000;
    });
    _applyFilters();
  }

  void _clearAllFilters() {
    setState(() {
      _showPremiumUrgentOnly = false;
      _showBillsOver2000 = false;
    });
    _applyFilters();
  }

  Color _getServiceTypeColor(String serviceType) {
    switch (serviceType) {
      case 'Premium':
        return Colors.purple;
      case 'Urgent':
        return Colors.orange;
      case 'Normal':
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking History'),
        backgroundColor: Colors.pink[100],
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadBookings,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16.0),
            color: Colors.grey[100],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filters',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilterChip(
                        label: const Text('Premium/Urgent'),
                        selected: _showPremiumUrgentOnly,
                        onSelected: (_) => _togglePremiumUrgentFilter(),
                        selectedColor: Colors.orange[100],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilterChip(
                        label: const Text('Bills > ₹2000'),
                        selected: _showBillsOver2000,
                        onSelected: (_) => _toggleAmountFilter(),
                        selectedColor: Colors.green[100],
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: _clearAllFilters,
                      child: const Text('Clear'),
                    ),
                  ],
                ),
                if (_showPremiumUrgentOnly || _showBillsOver2000)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      'Showing ${_filteredBookings.length} of ${_bookings.length} bookings',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Bookings List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredBookings.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.history,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _bookings.isEmpty 
                                  ? 'No bookings found'
                                  : 'No bookings match the selected filters',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 16,
                              ),
                            ),
                            if (_bookings.isNotEmpty && (_showPremiumUrgentOnly || _showBillsOver2000))
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: TextButton(
                                  onPressed: _clearAllFilters,
                                  child: const Text('Clear Filters'),
                                ),
                              ),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadBookings,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16.0),
                          itemCount: _filteredBookings.length,
                          itemBuilder: (context, index) {
                            final booking = _filteredBookings[index];
                            return _buildBookingCard(booking);
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard(Booking booking) {
    final dateFormatter = DateFormat('dd MMM yyyy, hh:mm a');
    
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with customer name and service type
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    booking.customerName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getServiceTypeColor(booking.serviceType).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _getServiceTypeColor(booking.serviceType),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    booking.serviceType,
                    style: TextStyle(
                      color: _getServiceTypeColor(booking.serviceType),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Customer details
            Row(
              children: [
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Age: ${booking.customerAge}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.history, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Visits: ${booking.previousVisits + 1}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Services
            if (booking.services.isNotEmpty) ...[
              const Text(
                'Services:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: booking.services.map((service) => Chip(
                  label: Text(
                    service,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: Colors.blue[50],
                  side: BorderSide(color: Colors.blue[200]!),
                )).toList(),
              ),
              const SizedBox(height: 8),
            ],

            // Products
            if (booking.products.isNotEmpty) ...[
              const Text(
                'Products:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: booking.products.map((product) => Chip(
                  label: Text(
                    product,
                    style: const TextStyle(fontSize: 12),
                  ),
                  backgroundColor: Colors.green[50],
                  side: BorderSide(color: Colors.green[200]!),
                )).toList(),
              ),
              const SizedBox(height: 8),
            ],

            // Promotional code
            if (booking.promotionalCode != null && booking.promotionalCode!.isNotEmpty) ...[
              Row(
                children: [
                  const Icon(Icons.local_offer, size: 16, color: Colors.orange),
                  const SizedBox(width: 4),
                  Text(
                    'Promo: ${booking.promotionalCode}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],

            // Bottom row with amount and date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Final Amount',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      '₹${booking.finalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Date of Visit',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                    Text(
                      dateFormatter.format(booking.dateOfVisit),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}