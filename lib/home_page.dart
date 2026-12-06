import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'auth_repository.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.watch<AuthRepository>();
    final user = authRepo.user;

    final providerId = (user != null && user.providerData.isNotEmpty)
        ? user.providerData.first.providerId
        : '';
    final signInMethod = providerId == 'google.com'
        ? 'Google account'
        : 'Email and password';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign out',
            onPressed: () => authRepo.signOut(),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 96, color: Colors.green),
              const SizedBox(height: 16),
              const Text(
                'Login Successful!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              if (user?.displayName != null)
                Text(user!.displayName!, style: const TextStyle(fontSize: 20)),
              Text(
                'Welcome, ${user?.email ?? 'No email'}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text('Signed in with: $signInMethod'),
              const SizedBox(height: 24),
              // Sign-out link
              TextButton(
                onPressed: () => authRepo.signOut(),
                child: const Text('Sign out'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
