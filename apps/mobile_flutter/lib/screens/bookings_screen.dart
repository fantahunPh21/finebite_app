import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.tabBookings)),
      body: Center(
        child: Text(t.bookingsEmptyPlaceholder),
      ),
    );
  }
}


