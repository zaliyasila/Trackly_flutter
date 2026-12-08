import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const TracklyApp());
}

class TracklyColors {
  static const Color bg = Color(0xFFF7F8FC);
  static const Color navy = Color(0xFF1E293B);
  static const Color slate = Color(0xFF64748B);
  static const Color softBlue = Color(0xFF93C5FD);
  static const Color pink = Color(0xFFFBCFE8);
  static const Color grayCard = Color(0xFFE2E8F0);
}

class TracklyApp extends StatelessWidget {
  const TracklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trackly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: TracklyColors.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: TracklyColors.navy),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TracklyColors.navy,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: TracklyColors.softBlue,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.check_circle_outline_rounded,
                size: 64,
                color: TracklyColors.navy,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Trackly',
              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Organize your daily activities effortlessly',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFFCBD5E1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: _selectedIndex == 0
              ? const DashboardView()
              : const ScheduleOnlyView(),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          backgroundColor: Colors.white,
          selectedItemColor: TracklyColors.navy,
          unselectedItemColor: TracklyColors.slate,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_rounded),
              label: "Today's Schedule",
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Dashboard',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: TracklyColors.navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Welcome back to Trackly!',
          style: TextStyle(
            fontSize: 14,
            color: TracklyColors.slate,
          ),
        ),
        const SizedBox(height: 18),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: TracklyColors.softBlue,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: TracklyColors.navy.withValues(alpha: 0.12),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Today's Summary",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: TracklyColors.navy,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      '60%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: TracklyColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                '3 out of 5 scheduled tasks have been completed',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: 0.6,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.35),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    TracklyColors.navy,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const Text(
          "Today's Schedule",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: TracklyColors.navy,
          ),
        ),
        const SizedBox(height: 12),
        const ScheduleListWidget(),
      ],
    );
  }
}

class ScheduleOnlyView extends StatelessWidget {
  const ScheduleOnlyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Schedule",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: TracklyColors.navy,
          ),
        ),
        SizedBox(height: 4),
        Text(
          '3 activities planned for today',
          style: TextStyle(
            fontSize: 14,
            color: TracklyColors.slate,
          ),
        ),
        SizedBox(height: 18),
        ScheduleListWidget(),
      ],
    );
  }
}

class ScheduleListWidget extends StatelessWidget {
  const ScheduleListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ScheduleCard(
          time: '09:00 - 10:30',
          status: '✓ Completed',
          title: 'Morning Class & Group Discussion',
          subtitle: 'Room 304 • Software Engineering',
          cardColor: TracklyColors.pink,
          statusColor: TracklyColors.navy,
          subtitleColor: TracklyColors.slate,
        ),
        SizedBox(height: 12),
        ScheduleCard(
          time: '13:00 - 15:00',
          status: '● In Progress',
          title: 'Working on the Trackly application project',
          subtitle: 'Frontend UI/UX & GitHub Integration',
          cardColor: TracklyColors.grayCard,
          statusColor: TracklyColors.navy,
          subtitleColor: TracklyColors.slate,
        ),
        SizedBox(height: 12),
        ScheduleCard(
          time: '19:00 - 20:30',
          status: 'Upcoming',
          title: 'Team Sync & Code Handover',
          subtitle: 'Online Meeting • Group 2',
          cardColor: TracklyColors.softBlue,
          statusColor: Colors.white,
          subtitleColor: Colors.white,
        ),
      ],
    );
  }
}

class ScheduleCard extends StatelessWidget {
  final String time;
  final String status;
  final String title;
  final String subtitle;
  final Color cardColor;
  final Color statusColor;
  final Color subtitleColor;

  const ScheduleCard({
    super.key,
    required this.time,
    required this.status,
    required this.title,
    required this.subtitle,
    required this.cardColor,
    required this.statusColor,
    required this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: TracklyColors.navy.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  time,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: TracklyColors.navy,
                  ),
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: TracklyColors.navy,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: subtitleColor,
            ),
          ),
        ],
      ),
    );
  }
}