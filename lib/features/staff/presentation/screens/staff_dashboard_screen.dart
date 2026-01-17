/// Staff Dashboard Screen
/// Staff interface for managing fashion data
library;
import 'package:flutter/material.dart';
import 'package:stylflo/core/theme/app_colors.dart';

class StaffDashboardScreen extends StatefulWidget {
  const StaffDashboardScreen({super.key});

  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Staff Dashboard'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Fashion Data Management',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Update fashion trends and manage outfit recommendations',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Management Tasks
            Text(
              'Tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _TaskCard(
              title: 'Update Fashion Trends',
              description: 'Add new trends and update seasonal recommendations',
              icon: Icons.trending_up,
              count: '12',
              onTap: () {
                // TODO: Navigate to trend management
              },
            ),
            const SizedBox(height: 12),
            _TaskCard(
              title: 'Manage Outfit Suggestions',
              description: 'Create and update outfit combinations',
              icon: Icons.checkroom,
              count: '34',
              onTap: () {
                // TODO: Navigate to outfit management
              },
            ),
            const SizedBox(height: 12),
            _TaskCard(
              title: 'Fabric Classification',
              description: 'Assist in classifying clothing fabrics',
              icon: Icons.category,
              count: '8',
              onTap: () {
                // TODO: Navigate to fabric classification
              },
            ),
            const SizedBox(height: 12),
            _TaskCard(
              title: 'Review User Feedback',
              description: 'Check feedback from users and improve recommendations',
              icon: Icons.feedback,
              count: '23',
              onTap: () {
                // TODO: Navigate to feedback review
              },
            ),
            const SizedBox(height: 24),
            // Recent Activity
            Text(
              'Recent Activity',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _ActivityItem(
                      title: 'New trend added',
                      subtitle: 'Summer 2024 Collection',
                      time: '2 hours ago',
                    ),
                    const Divider(),
                    _ActivityItem(
                      title: 'Outfit suggestion created',
                      subtitle: 'Casual Weekend',
                      time: '4 hours ago',
                    ),
                    const Divider(),
                    _ActivityItem(
                      title: 'Fabric classification reviewed',
                      subtitle: '5 items processed',
                      time: 'Yesterday',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final String count;
  final VoidCallback onTap;

  const _TaskCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppColors.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: Theme.of(context).textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  count,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;

  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
        Text(
          time,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.outline,
              ),
        ),
      ],
    );
  }
}
