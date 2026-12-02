import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/auth_providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  String _signInMethod(User? user) {
    final providers = user?.providerData.map((p) => p.providerId) ?? [];
    if (providers.contains('google.com')) return 'Google';
    if (providers.contains('password')) return 'Email and password';
    return 'Unknown';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateProvider).value;
    final isLoading = ref.watch(authControllerProvider).isLoading;

    final name = user?.displayName;
    final displayName = (name == null || name.isEmpty) ? 'No name set' : name;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Name'),
            subtitle: Text(displayName),
          ),
          ListTile(
            leading: const Icon(Icons.email),
            title: const Text('Email'),
            subtitle: Text(user?.email ?? 'No email'),
          ),
          ListTile(
            leading: const Icon(Icons.login),
            title: const Text('Sign-in method'),
            subtitle: Text(_signInMethod(user)),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: isLoading
                ? null
                : () => ref.read(authControllerProvider.notifier).signOut(),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
