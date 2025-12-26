// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get appTitle => 'ፋይንባይት';

  @override
  String get homeTitle => 'መነሻ';

  @override
  String get availableTables => 'የቀሩ ጠረጴዛዎች';

  @override
  String get book => 'ቦታ ይያዙ';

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

/// The translations for Amharic, as used in Ethiopia (`am_ET`).
class AppLocalizationsAmEt extends AppLocalizationsAm {
  AppLocalizationsAmEt() : super('am_ET');

  @override
  String get appTitle => 'ፋይንባይት';

  @override
  String get homeTitle => 'ተጎብኝ';

  @override
  String get availableTables => 'የቀሩ ጠረጴዛዎች';

  @override
  String get book => 'ቦታ ይያዙ';

  @override
  String get tabExplore => 'ተጎብኝ';

  @override
  String get tabBookings => 'ቦታዎቼ';

  @override
  String get tabSettings => 'ማስተካከያ';

  @override
  String get bookingsEmptyPlaceholder => 'ጊዜ የተያዘ ቦታ የለም';

  @override
  String get language => 'ቋንቋ';

  @override
  String get preferences => 'ምርጫዎች';

  @override
  String get preferencesSubtitle => 'ምግብ አይነት፣ ምግብ እጅግ የሚጠበቅ፣ ክንውን';

  @override
  String get city => 'ከተማ';

  @override
  String get selectCity => 'ከተማ ይምረጡ';

  @override
  String get addisAbaba => 'አዲስ አበባ';

  @override
  String discount(int percent) {
    return '$percent% ቅናሽ';
  }

  @override
  String get availableSlots => 'የሚገኙ ጊዜዎች';

  @override
  String get viewDetails => 'ዝርዝሮች ይመልከቱ';

  @override
  String timeSlot(Object start, Object end) {
    return '$start - $end';
  }

  @override
  String remaining(int count) {
    return '$count የቀረ';
  }

  @override
  String get description => 'መግለጫ';

  @override
  String get reviews => 'ግምገማዎች';

  @override
  String get selectTimeSlot => 'ጊዜ ይምረጡ';

  @override
  String get guestCount => 'የእንግዶች ብዛት';

  @override
  String get confirmBooking => 'ቦታ ያረጋግጡ';

  @override
  String get bookingFee => 'የቦታ ክፍያ';

  @override
  String get back => 'ተመለስ';

  @override
  String get available => 'ይገኛል';

  @override
  String get allDay => 'ሁሉም ሰዓት';

  @override
  String get all => 'ሁሉም';

  @override
  String guests(int min, int max) {
    return '$min-$max እንግዶች';
  }

  @override
  String get yourAccount => 'የእርስዎ መለያ';

  @override
  String get news => 'ዜና';

  @override
  String get history => 'ታሪክ';

  @override
  String get editYourDetails => 'ዝርዝሮችዎን ያርትዑ';

  @override
  String get enterCode => 'ኮድ ያስገቡ';

  @override
  String get inviteFriends => 'ጓደኞችን ይጋብዙ';

  @override
  String get helpAndContact => 'እርዳታ እና አገናኝ';

  @override
  String get howItWorks => 'እንዴት ይሰራል?';

  @override
  String get contactUs => 'እኛን ያግኙን';

  @override
  String get accountActions => 'የመለያ ተግባራት';

  @override
  String get signOut => 'ውጣ';

  @override
  String get deleteAccount => 'መለያ ሰርዝ';
}
