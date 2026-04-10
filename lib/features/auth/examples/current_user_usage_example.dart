// ignore_for_file: unused_local_variable, unreachable_from_main

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/current_user_provider.dart';

/// Example 1: Display current user information in a widget
class UserProfileExample extends ConsumerWidget {
  const UserProfileExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.when(
      data: (user) {
        // User data is available
        return Column(
          children: [
            Text('Name: ${user.name}'),
            Text('Email: ${user.email}'),
            Text('Role: ${user.role}'),
            if (user.phone != null) Text('Phone: ${user.phone}'),
            if (user.status != null) Text('Status: ${user.status}'),
          ],
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => Text('Error: $error'),
    );
  }
}

/// Example 2: Refresh user data manually
class RefreshUserExample extends ConsumerWidget {
  const RefreshUserExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        // Refresh current user data
        ref.read(currentUserProvider.notifier).refresh();
      },
      child: const Text('Refresh User Data'),
    );
  }
}

/// Example 3: Check if user is admin
class AdminCheckExample extends ConsumerWidget {
  const AdminCheckExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.maybeWhen(
      data: (user) {
        final isAdmin = user.role.toUpperCase() == 'ADMIN';
        return isAdmin
            ? const Text('You are an admin')
            : const Text('You are a regular user');
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}

/// Example 4: Use user data in a stateful widget
class StatefulUserExample extends ConsumerStatefulWidget {
  const StatefulUserExample({super.key});

  @override
  ConsumerState<StatefulUserExample> createState() => _StatefulUserExampleState();
}

class _StatefulUserExampleState extends ConsumerState<StatefulUserExample> {
  @override
  void initState() {
    super.initState();
    // Fetch user data on init if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(currentUserProvider.notifier).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.when(
      data: (user) => Text('Welcome, ${user.name}!'),
      loading: () => const CircularProgressIndicator(),
      error: (error, stack) => const Text('Failed to load user'),
    );
  }
}

/// Example 5: Listen to user changes and show toast
class UserChangeListenerExample extends ConsumerWidget {
  const UserChangeListenerExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen to user changes
    ref.listen<AsyncValue<dynamic>>(
      currentUserProvider,
      (previous, next) {
        next.whenOrNull(
          data: (user) {
            // Show toast when user data is loaded
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('User loaded: ${user.name}')),
            );
          },
          error: (error, stack) {
            // Show error toast
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: $error')),
            );
          },
        );
      },
    );

    return const Placeholder();
  }
}

/// Example 6: Conditional rendering based on user role
class RoleBasedWidgetExample extends ConsumerWidget {
  const RoleBasedWidgetExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserProvider);

    return currentUserAsync.maybeWhen(
      data: (user) {
        switch (user.role.toUpperCase()) {
          case 'ADMIN':
            return const Text('Admin Dashboard');
          case 'USER':
            return const Text('User Dashboard');
          default:
            return const Text('Unknown Role');
        }
      },
      orElse: () => const CircularProgressIndicator(),
    );
  }
}

/// Example 7: Get user synchronously (if already loaded)
class SyncUserAccessExample extends ConsumerWidget {
  const SyncUserAccessExample({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Get current value without watching (won't rebuild on changes)
    final currentUserAsync = ref.read(currentUserProvider);

    // Check if data is available
    final user = currentUserAsync.valueOrNull;
    if (user != null) {
      return Text('Current user: ${user.name}');
    }

    return const Text('User not loaded yet');
  }
}
