import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../api/auth_api.dart';
import '../models/user.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late Future<User?> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = getCurrentUser();
  }

  void _refreshUser() {
    setState(() {
      _userFuture = getCurrentUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Black header with user name
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 8,
              bottom: 20,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              color: Colors.black,
            ),
            child: FutureBuilder<User?>(
              future: _userFuture,
              builder: (context, snapshot) {
                final userName = snapshot.data?.name ?? 'Guest';
                return Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    userName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                );
              },
            ),
          ),
          // Content
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Your account section
                _SectionHeader(title: t.yourAccount),
                _SettingsItem(
                  icon: Icons.article_outlined,
                  title: t.news,
                  onTap: () {
                    // TODO: Navigate to news
                  },
                ),
                _SettingsItem(
                  icon: Icons.access_time,
                  title: t.history,
                  onTap: () {
                    // TODO: Navigate to history
                  },
                ),
                _SettingsItem(
                  icon: Icons.alternate_email,
                  title: t.editYourDetails,
                  onTap: () {
                    // TODO: Navigate to edit details
                  },
                ),
                _SettingsItem(
                  icon: Icons.lock_outline,
                  title: t.enterCode,
                  onTap: () {
                    // TODO: Show code input dialog
                  },
                ),
                _SettingsItem(
                  icon: Icons.people_outline,
                  title: t.inviteFriends,
                  onTap: () {
                    // TODO: Navigate to invite friends
                  },
                ),
                const SizedBox(height: 24),
                // Help and Contact section
                _SectionHeader(title: t.helpAndContact),
                _SettingsItem(
                  icon: Icons.help_outline,
                  title: t.howItWorks,
                  onTap: () {
                    // TODO: Navigate to how it works
                  },
                ),
                _SettingsItem(
                  icon: Icons.chat_bubble_outline,
                  title: t.contactUs,
                  onTap: () {
                    // TODO: Navigate to contact
                  },
                ),
                const SizedBox(height: 24),
                // Account Actions section
                _SectionHeader(title: t.accountActions),
                _SettingsItem(
                  icon: Icons.logout,
                  title: t.signOut,
                  onTap: () {
                    // TODO: Sign out
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(t.signOut),
                        content: const Text('Are you sure you want to sign out?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              Navigator.pop(context);
                              await logout();
                              // TODO: Navigate to login screen or clear app state
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Signed out successfully')),
                                );
                                _refreshUser();
                              }
                            },
                            child: Text(t.signOut),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                _SettingsItem(
                  icon: Icons.delete_outline,
                  title: t.deleteAccount,
                  textColor: Colors.red,
                  onTap: () {
                    // TODO: Delete account
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text(t.deleteAccount),
                        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              // TODO: Implement delete account
                            },
                            style: TextButton.styleFrom(foregroundColor: Colors.red),
                            child: Text(t.deleteAccount),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.black87,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: textColor ?? Colors.black87,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: textColor ?? Colors.black87,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}
