import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import '../../bloc/dashboard_bloc.dart';
import '../../bloc/dashboard_state.dart';


class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          if (MediaQuery.of(context).size.width > 900)
            Container(
              width: 280,
              color: const Color(0xFF1E1E2D),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Row(
                      children: [
                        Icon(Icons.rocket_launch, color: Color(0xFF6366F1)),
                        SizedBox(width: 12),
                        Text(
                          'NEAT APP',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _SidebarItem(icon: Icons.dashboard, label: 'Dashboard', isActive: true),
                  _SidebarItem(icon: Icons.analytics, label: 'Analytics'),
                  _SidebarItem(icon: Icons.people, label: 'Users'),
                  _SidebarItem(icon: Icons.settings, label: 'Settings'),
                  const Spacer(),
                  _SidebarItem(icon: Icons.logout, label: 'Logout'),
                  const SizedBox(height: 32),
                ],
              ),
            ),

          // Main Content
          Expanded(
            child: Container(
              color: const Color(0xFFF8FAFC),
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Overview',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
                          const SizedBox(width: 16),
                          const CircleAvatar(
                            backgroundColor: Color(0xFF6366F1),
                            child: Text('AD', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  // Stats Cards
                  BlocBuilder<DashboardBloc, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is DashboardLoaded) {
                        return Row(
                          children: [
                            _StatCard(
                              title: 'Total Users',
                              value: state.stats['Total Users'] ?? '0',
                              color: Colors.blue,
                              icon: Icons.people,
                              index: 0,
                            ),
                            _StatCard(
                              title: 'Revenue',
                              value: state.stats['Revenue'] ?? '0',
                              color: Colors.green,
                              icon: Icons.attach_money,
                              index: 1,
                            ),
                            _StatCard(
                              title: 'Active Tasks',
                              value: state.stats['Active Tasks'] ?? '0',
                              color: Colors.orange,
                              icon: Icons.task_alt,
                              index: 2,
                            ),
                          ],
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Recent Activity',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: FadeInUp(
                      delay: const Duration(milliseconds: 600),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: 10,
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemBuilder: (context, index) => ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Colors.grey[100],
                              child: const Icon(Icons.person_outline),
                            ),
                            title: Text('User Action ${index + 1}'),
                            subtitle: const Text('Updated status to completed'),
                            trailing: Text('${index + 1}h ago'),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const _SidebarItem({
    required this.icon,
    required this.label,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF6366F1).withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Icon(icon, color: isActive ? const Color(0xFF6366F1) : Colors.grey[400]),
          title: Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.grey[400],
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          onTap: () {},
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;
  final int index;

  const _StatCard({
    required this.title,
    required this.value,
    required this.color,
    required this.icon,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FadeInDown(
        delay: Duration(milliseconds: 200 * index),
        child: Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
