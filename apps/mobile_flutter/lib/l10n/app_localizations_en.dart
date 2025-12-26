// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Finebite';

  @override
  String get homeTitle => 'Explore';

  @override
  String get availableTables => 'Available tables';

  @override
  String get book => 'Book';

  @override
  String get tabExplore => 'Explore';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabSettings => 'Settings';

  @override
  String get bookingsEmptyPlaceholder => 'No bookings yet';

  @override
  String get language => 'Language';

  @override
  String get preferences => 'Preferences';

  @override
  String get preferencesSubtitle => 'Cuisine, dietary, radius';

  @override
  String get city => 'City';

  @override
  String get selectCity => 'Select city';

  @override
  String get addisAbaba => 'Addis Ababa';

  @override
  String discount(int percent) {
    return '$percent% OFF';
  }

  @override
  String get availableSlots => 'Available slots';

  @override
  String get viewDetails => 'View details';

  @override
  String timeSlot(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String remaining(int count) {
    return '$count left';
  }

  @override
  String get description => 'Description';

  @override
  String get reviews => 'Reviews';

  @override
  String get selectTimeSlot => 'Select time slot';

  @override
  String get guestCount => 'Number of guests';

  @override
  String get confirmBooking => 'Confirm booking';

  @override
  String get bookingFee => 'Booking fee';

  @override
  String get back => 'Back';

  @override
  String get available => 'Available';

  @override
  String get allDay => 'All day';

  @override
  String get all => 'All';

  @override
  String guests(int min, int max) {
    return '$min-$max guests';
  }

  @override
  String get yourAccount => 'Your account';

  @override
  String get news => 'News';

  @override
  String get history => 'History';

  @override
  String get editYourDetails => 'Edit your details';

  @override
  String get enterCode => 'Enter code';

  @override
  String get inviteFriends => 'Invite friends';

  @override
  String get helpAndContact => 'Help and Contact';

  @override
  String get howItWorks => 'How it works?';

  @override
  String get contactUs => 'Contact us';

  @override
  String get accountActions => 'Account Actions';

  @override
  String get signOut => 'Sign out';

  @override
  String get deleteAccount => 'Delete account';
}
