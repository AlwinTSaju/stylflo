/// Admin Dashboard Screen
/// Admin panel for user and system management
library;
import 'package:flutter/material.dart';
import 'package:stylflo/core/theme/app_colors.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Overview
            Text(
              'System Overview',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _StatCard(
                  label: 'Total Users',
                  value: '1,234',
                  icon: Icons.people,
                  color: AppColors.primary,
                ),
                _StatCard(
                  label: 'Active Sessions',
                  value: '456',
                  icon: Icons.login,
                  color: AppColors.secondary,
                ),
                _StatCard(
                  label: 'Recommendations',
                  value: '2,891',
                  icon: Icons.style,
                  color: AppColors.tertiary,
                ),
                _StatCard(
                  label: 'System Health',
                  value: '99.8%',
                  icon: Icons.health_and_safety,
                  color: AppColors.success,
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Management Sections
            Text(
              'Management',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _ManagementOption(
              title: 'Manage Users',
              subtitle: 'View and manage all users',
              icon: Icons.people,
              onTap: () {
                // TODO: Navigate to user management
              },
            ),
            const SizedBox(height: 12),
            _ManagementOption(
              title: 'Fashion Rules',
              subtitle: 'Configure recommendation rules',
              icon: Icons.rule,
              onTap: () {
                // TODO: Navigate to fashion rules
              },
            ),
            const SizedBox(height: 12),
            _ManagementOption(
              title: 'Fabric Categories',
              subtitle: 'Manage fabric types and properties',
              icon: Icons.category,
              onTap: () {
                // TODO: Navigate to fabric categories
              },
            ),
            const SizedBox(height: 12),
            _ManagementOption(
              title: 'System Logs',
              subtitle: 'View system activity and logs',
              icon: Icons.description,
              onTap: () {
                // TODO: Navigate to system logs
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ManagementOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ManagementOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
