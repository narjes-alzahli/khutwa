import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:khutwa/l10n/app_localizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _hideRoutes = false;
  bool _privateAccount = false;
  String _selectedLanguage = 'ar';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.profile),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        child: Text(
                          'U',
                          style: TextStyle(
                            fontSize: 40,
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'User Name',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'user@example.com',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Settings section
              Text(
                l10n.settings,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              
              const SizedBox(height: 16),
              
              // Privacy settings
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined),
                      title: Text(l10n.privacy),
                      subtitle: Text('Manage your privacy settings'),
                    ),
                    SwitchListTile(
                      title: Text(l10n.hideRoutes),
                      subtitle: Text('Hide your walking routes from others'),
                      value: _hideRoutes,
                      onChanged: (value) {
                        setState(() => _hideRoutes = value);
                      },
                    ),
                    SwitchListTile(
                      title: Text(l10n.privateAccount),
                      subtitle: Text('Make your account private'),
                      value: _privateAccount,
                      onChanged: (value) {
                        setState(() => _privateAccount = value);
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Language settings
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(l10n.language),
                      subtitle: Text('Choose your preferred language'),
                    ),
                    RadioListTile<String>(
                      title: Text(l10n.arabic),
                      value: 'ar',
                      groupValue: _selectedLanguage,
                      onChanged: (value) {
                        setState(() => _selectedLanguage = value!);
                        // TODO: Implement language change
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Language change coming soon')),
                        );
                      },
                    ),
                    RadioListTile<String>(
                      title: Text(l10n.english),
                      value: 'en',
                      groupValue: _selectedLanguage,
                      onChanged: (value) {
                        setState(() => _selectedLanguage = value!);
                        // TODO: Implement language change
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Language change coming soon')),
                        );
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Logout button
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('Logout'),
                      content: Text('Are you sure you want to logout?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            context.go('/login');
                          },
                          child: Text(
                            l10n.logout,
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.logout),
                label: Text(l10n.logout),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
