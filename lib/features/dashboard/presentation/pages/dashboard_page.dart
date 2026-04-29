import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_web_app/features/games/presentation/pages/memory_match_page.dart';
import '../../../auth/bloc/auth_bloc.dart';
import '../../../auth/bloc/auth_event.dart';
import '../../bloc/dashboard_bloc.dart';
import '../../bloc/dashboard_state.dart';
import '../widgets/sidebar_widget.dart';
import '../widgets/statu_card.dart';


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
              width: 280.w,
              color: const Color(0xFF1E1E2D),
              child: Column(
                children: [
                   Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Row(
                      children: [
                        Icon(Icons.rocket_launch, color: Color(0xFF6366F1), size: 24.sp),
                        SizedBox(width: 12.w),
                        Text(
                          'PLAY  yER',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                   SizedBox(height: 32.h),
                   SidebarItem(icon: Icons.dashboard, label: 'Dashboard', isActive: true),
                   SidebarItem(icon: Icons.games, label: 'Games', onTap: () {
                     Navigator.push(context, MaterialPageRoute(builder: (_) => const MemoryMatchPage()));
                   }),
                   SidebarItem(icon: Icons.analytics, label: 'Analytics'),
                   SidebarItem(icon: Icons.people, label: 'Users'),
                   SidebarItem(icon: Icons.settings, label: 'Settings'),
                  const Spacer(),
                   SidebarItem(
                    icon: Icons.logout,
                    label: 'Logout',
                    onTap: () {
                      context.read<AuthBloc>().add(LogoutRequested());
                    },
                  ),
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
                      Text(
                        'Overview',
                        style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: [
                          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
                          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
                           SizedBox(width: 16.w),
                          const CircleAvatar(
                            backgroundColor: Color(0xFF6366F1),
                            child: Text('AD', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ],
                  ),
                   SizedBox(height: 32.h),
                  // Stats Cards
                  BlocBuilder<DashboardBloc, DashboardState>(
                    builder: (context, state) {
                      if (state is DashboardLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state is DashboardLoaded) {
                        return Row(
                          children: [
                            StatCard(
                              title: 'Total Users',
                              value: state.stats['Total Users'] ?? '0',
                              color: Colors.blue,
                              icon: Icons.people,
                              index: 0,
                            ),
                            StatCard(
                              title: 'Revenue',
                              value: state.stats['Revenue'] ?? '0',
                              color: Colors.green,
                              icon: Icons.attach_money,
                              index: 1,
                            ),
                            StatCard(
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
                   SizedBox(height: 32.h),
                   Text(
                    'Recent Activity',
                    style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                  ),
                   SizedBox(height: 16.h),
                  Expanded(
                    child: FadeInUp(
                      delay: const Duration(milliseconds: 600),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10.r,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ListView.separated(
                          padding:  EdgeInsets.all(16.sp),
                          itemCount: 10,
                          separatorBuilder: (_, __) =>  Divider(height: 1.h),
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
