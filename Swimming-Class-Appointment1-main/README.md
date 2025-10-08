# SwimEase - Flutter Swimming Lesson Booking App

SwimEase is a comprehensive Flutter-based mobile application that allows customers to book swimming lessons, upload necessary documents (like waiver forms or IDs), reserve time slots, and pay online for their classes. It can be used by swimming schools, sports centers, or private instructors.

## Features

### ✅ Form & Input Handling Activities
1. **Basic Form** - Simple TextFormField for username input with validation
2. **Login Form** - Email and password fields with "@" validation and password requirements
3. **Registration Form** - Complete registration with name, email, password, and confirm password
4. **Mixed Input Form** - Different input types: TextField, Checkbox, Switch, and Dropdown
5. **Dropdown Form** - User role selection (Admin, User, Instructor, Manager)
6. **Date & Time Form** - Date picker and time picker for appointment scheduling
7. **Controller Form** - Text controller demonstration with capture and display functionality
8. **Local Data Form** - Form that saves data to local list and displays submitted entries

### ✅ SwimEase Specific Features
- **Document Tracker** - Waiver forms and medical clearance tracking
- **Ordering & Payment Process** - Complete booking flow with price calculation
- **Reservation System** - Date and time slot selection
- **Payment System** - Integrated pricing and payment confirmation

## App Structure

```
lib/
├── main.dart                 # App entry point
└── screens/
    ├── home_screen.dart      # Main navigation screen
    ├── basic_form_screen.dart
    ├── login_form_screen.dart
    ├── registration_form_screen.dart
    ├── mixed_input_form_screen.dart
    ├── dropdown_form_screen.dart
    ├── date_time_form_screen.dart
    ├── controller_form_screen.dart
    ├── local_data_form_screen.dart
    └── booking_screen.dart   # Main SwimEase booking feature
```

## Getting Started

### Prerequisites
- Flutter SDK (3.0.0 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd Wela-swim-app
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Form Features Demonstrated

### 1. Basic Form (`basic_form_screen.dart`)
- TextFormField with validation
- Username length validation (minimum 3 characters)
- Success message on valid submission

### 2. Login Form (`login_form_screen.dart`)
- Email field with "@" symbol validation
- Password field with minimum length requirement
- Password visibility toggle
- Form validation using GlobalKey<FormState>

### 3. Registration Form (`registration_form_screen.dart`)
- Name, email, password, and confirm password fields
- Email format validation
- Password confirmation matching
- Password visibility toggles

### 4. Mixed Input Form (`mixed_input_form_screen.dart`)
- TextField for text input
- Checkbox for terms agreement
- Switch for notification preferences
- Dropdown for option selection
- Form data display in dialog

### 5. Dropdown Form (`dropdown_form_screen.dart`)
- User role selection dropdown
- Role-specific icons and descriptions
- Permission information display
- Form validation and submission

### 6. Date & Time Form (`date_time_form_screen.dart`)
- Date picker with custom styling
- Time picker with custom styling
- Date and time validation
- Appointment scheduling confirmation

### 7. Controller Form (`controller_form_screen.dart`)
- TextEditingController usage
- Real-time text capture and display
- Clear functionality
- Character count display

### 8. Local Data Form (`local_data_form_screen.dart`)
- Form data storage in local list
- Data persistence during session
- Display of all submitted entries
- Clear all data functionality

### 9. Booking Screen (`booking_screen.dart`)
- Complete swimming lesson booking system
- Personal information collection
- Lesson type and instructor selection
- Date and time scheduling
- Document requirement tracking
- Price calculation and summary
- Booking confirmation

## UI/UX Features

- **Modern Material Design 3** - Clean, modern interface
- **Gradient Backgrounds** - Beautiful color gradients for each screen
- **Responsive Design** - Works on different screen sizes
- **Form Validation** - Comprehensive input validation
- **User Feedback** - SnackBars, dialogs, and visual feedback
- **Navigation** - Smooth navigation between screens
- **Accessibility** - Proper labels and semantic structure

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  intl: ^0.18.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
```

## Screenshots

The app includes 9 different screens, each demonstrating various Flutter form and input handling techniques:

1. **Home Screen** - Grid layout with navigation cards
2. **Basic Form** - Simple username input
3. **Login Form** - Email/password authentication
4. **Registration Form** - Complete user registration
5. **Mixed Input Form** - Various input types
6. **Dropdown Form** - Role selection
7. **Date & Time Form** - Scheduling interface
8. **Controller Form** - Text controller demo
9. **Local Data Form** - Data storage and display
10. **Booking Screen** - Complete booking system

## Future Enhancements

- Database integration for persistent data storage
- User authentication system
- Payment gateway integration
- Push notifications
- Calendar integration
- Instructor dashboard
- Admin panel
- Multi-language support

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

For questions or support, please contact the development team.

---

**SwimEase** - Making swimming lesson booking easy and efficient! 🏊‍♀️🏊‍♂️
