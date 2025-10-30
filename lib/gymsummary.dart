import 'package:flutter/material.dart';

class GymUsersSummaryScreen extends StatelessWidget {
  const GymUsersSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const totalUsers = 500;
    const activeUsers = 300;
    const inactiveUsers = 200;
    const subscriptionsThisMonth = 120;

    final cardsData = [
      {
        'title': 'Total Users',
        'count': totalUsers,
        'icon': Icons.group,
        'colors': [Color(0xFF2193b0), Color(0xFF6dd5ed)],
      },
      {
        'title': 'Active Users',
        'count': activeUsers,
        'icon': Icons.check_circle,
        'colors': [Color(0xFF56ab2f), Color(0xFFa8e063)],
      },
      {
        'title': 'Inactive Users',
        'count': inactiveUsers,
        'icon': Icons.remove_circle,
        'colors': [Color(0xFFee7752), Color(0xFFe73c7e)],
      },
      {
        'title': 'Subscriptions This Month',
        'count': subscriptionsThisMonth,
        'icon': Icons.playlist_add_check,
        'colors': [Color(0xFF614385), Color(0xFF516395)],
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Gym Dashboard',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              Expanded(
                child: GridView.builder(
                  itemCount: cardsData.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (_, index) {
                    final item = cardsData[index];
                    return _StatCard(
                      title: item['title'] as String,
                      count: item['count'] as int,
                      iconData: item['icon'] as IconData,
                      colors: item['colors'] as List<Color>,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final int count;
  final IconData iconData;
  final List<Color> colors;

  const _StatCard({
    required this.title,
    required this.count,
    required this.iconData,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final bool longTitle = title.length > 18;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: colors.last.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  shape: BoxShape.circle,
                ),
                child: Icon(iconData, color: Colors.white, size: 28),
              ),

              // Count
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              // Dynamic Title
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: longTitle ? 14 : 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
