# Beauty Salon App 💄✨

A comprehensive Flutter application for managing beauty salon services, bookings, and customer history. This app provides a complete solution for beauty salons to handle service bookings with dynamic pricing calculations and customer management.

**Developed by:** Akashdeep Sant

## 📖 About

This Beauty Salon Management App is designed to streamline salon operations with an intuitive interface for booking services and managing customer history. The app features a comprehensive billing system with loyalty rewards, promotional codes, and detailed transaction tracking.

## 🚀 Features

### Section A - Service Booking Screen
- **Customer Information**: Name and Age input with validation
- **Service Selection**: Multiple service options (Haircut, Hair Color, Facial, Manicure, Pedicure)
- **Product Selection**: Optional products (Shampoo, Conditioner, Mask)
- **Service Type**: Radio button selection (Normal, Urgent +15%, Premium +25%)
- **Promotional Codes**: Support for discount codes (e.g., BEAUTY10)
- **Real-time Billing**: Live calculation with detailed breakdown

### Section B - Advanced Billing System
- **Base Pricing**: Individual service and product costs
- **Loyalty Discounts**: 
  - 10% off for customers with ≥3 previous visits
  - 20% off for customers with ≥5 previous visits
- **Service Type Surcharges**:
  - Urgent: +15%
  - Premium: +25%
- **Promotional Discounts**: Code-based discounts (BEAUTY10 = 10% off)
- **GST Calculation**: 18% GST on final amount
- **Detailed Bill Breakdown**: Step-by-step calculation display

### Section C - History & Analytics
- **Complete Booking History**: All past visits with details
- **Advanced Filtering**:
  - Show only Premium/Urgent services
  - Filter bills greater than ₹2000
- **Rich Data Display**: Customer info, services, products, amounts, dates
- **Visual Service Type Indicators**: Color-coded service types

## 💰 Pricing Structure

### Services
| Service | Price (₹) |
|---------|----------|
| Haircut | 500 |
| Hair Color | 1500 |
| Facial | 1000 |
| Manicure | 700 |
| Pedicure | 800 |

### Products
| Product | Price (₹) |
|---------|----------|
| Shampoo | 300 |
| Conditioner | 350 |
| Mask | 400 |

### Billing Formula
1. **Base Total** = Sum of selected services + products
2. **Loyalty Discount** = Apply based on previous visits
3. **Promotional Discount** = Apply code-based discount (after loyalty)
4. **Service Surcharge** = Apply Urgent/Premium charges
5. **GST** = 18% of total after discounts and surcharges
6. **Final Amount** = All calculations combined

## 🏗️ Technical Architecture

### Technology Stack
- **Framework**: Flutter 3.32.8
- **Database**: SQLite with sqflite
- **State Management**: StatefulWidget with setState
- **Date Handling**: intl package for formatting
- **Architecture**: Clean separation of models, services, and UI components

### Project Structure
```
lib/
├── main.dart                     # App entry point
├── models/
│   ├── booking.dart             # Booking data model
│   └── pricing.dart             # Pricing configuration
├── screens/
│   ├── home_screen.dart         # Bottom navigation container
│   ├── service_booking_screen.dart # Main booking form
│   └── history_screen.dart      # Booking history with filters
└── services/
    └── database_service.dart    # SQLite database operations
```

## 📱 User Interface

### Service Booking Screen
- Clean, card-based layout with sections
- Real-time price calculation
- Form validation and error handling
- Detailed billing breakdown display
- Save and reset functionality

### History Screen
- Filterable booking list
- Visual service type indicators
- Comprehensive booking details
- Pull-to-refresh functionality
- Empty state handling

### Navigation
- Bottom navigation between booking and history
- Consistent pink theme throughout
- Material Design components

## 🚦 Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)
- Android Studio / VS Code
- Android device or emulator

### Installation
1. **Clone the repository**
   ```bash
   git clone https://github.com/akashdeep28404/Beauty-Salon.git
   cd Beauty-Salon
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Build for Release
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release
```

## 🧪 Testing

### Run Tests
```bash
flutter test
```

### Run Analysis
```bash
flutter analyze
```

## 📋 Usage Examples

### Example 1: Regular Customer with Loyalty Discount
- **Customer**: Sarah (25 years, 3 previous visits)
- **Services**: Haircut (₹500) + Facial (₹1000)
- **Products**: Shampoo (₹300)
- **Service Type**: Normal
- **Calculation**:
  - Base Total: ₹1800
  - Loyalty Discount (10%): -₹180
  - After Discount: ₹1620
  - GST (18%): ₹291.60
  - **Final Amount**: ₹1911.60

### Example 2: Premium Service with Promo Code
- **Customer**: Mike (30 years, 1 previous visit)
- **Services**: Hair Color (₹1500)
- **Products**: Conditioner (₹350) + Mask (₹400)
- **Service Type**: Premium (+25%)
- **Promo Code**: BEAUTY10
- **Calculation**:
  - Base Total: ₹2250
  - Promotional Discount (10%): -₹225
  - After Promo: ₹2025
  - Premium Surcharge (25%): +₹506.25
  - After Surcharge: ₹2531.25
  - GST (18%): ₹455.63
  - **Final Amount**: ₹2986.88

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 👨‍💻 Developer

**Akashdeep Sant**
- 📧 Email: akashdeep28404.ad@gmail.com
- 📱 Phone: +91 7719520278
- 💼 GitHub: [@akashdeep28404](https://github.com/akashdeep28404)

## 📞 Support

For support or queries, feel free to contact me directly or create an issue in the GitHub repository.

---

*Built with ❤️ using Flutter*
