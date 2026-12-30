import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';
import 'insights_page.dart';
import 'profile_page.dart';
import 'sleep_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: _selectedIndex == 0 ? AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 52,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Image.asset(
            'assets/images/SleepLoop_logo.png',
            fit: BoxFit.contain,
          ),
        ),
        title: const Text(
          'SleepLoop',
          style: AppTheme.appBarTitleStyle,
        ),
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
      ) : null,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Good Morning, Chirayu!',
              style: AppTheme.sectionTitleStyle,
            ),
            const SizedBox(height: 4),
            const Text(
              "Ready for a better night's sleep?",
              style: AppTheme.bodyStyle,
            ),
            const SizedBox(height: 24),
            const Text(
              'Your Sleep Overview',
              style: AppTheme.sectionTitleStyle,
            ),
            const SizedBox(height: 4),
            const Text(
              "Here's how you've been sleeping lately.",
              style: AppTheme.bodyStyle,
            ),
            const SizedBox(height: 20),
            _buildSleepSummaryCard(),
            const SizedBox(height: 24),
            const Text(
              'Quick Statistics',
              style: AppTheme.registerTitleStyle,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatisticCard(
                    icon: Icons.nights_stay_outlined,
                    label: 'Average Sleep',
                    value: '7h 20m',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatisticCard(
                    icon: Icons.flag_outlined,
                    label: 'Sleep Goal',
                    value: '8 hours',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Sleep Schedule',
              style: AppTheme.registerTitleStyle,
            ),
            const SizedBox(height: 12),
            _buildScheduleCard(),
          ],
            ),
          ),
          const SleepPage(),
          const InsightsPage(),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.backgroundColor,
          selectedItemColor: AppTheme.primaryColor,
          unselectedItemColor: AppTheme.textSecondaryColor,
          selectedLabelStyle: AppTheme.bodyStyle.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppTheme.primaryColor,
          ),
          unselectedLabelStyle: AppTheme.bodyStyle.copyWith(
            fontSize: 12,
          ),
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bedtime_rounded),
              label: 'Sleep',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.insights_rounded),
              label: 'Insights',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
    );
  }

  Widget _buildSleepSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.iconBackgroundColor,
        borderRadius: AppTheme.standardBorderRadius,
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.bedtime_rounded,
                color: AppTheme.primaryColor,
                size: 28,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Total Sleep',
                  style: AppTheme.bodyStyle,
                ),
              ),
              Text(
                '7h 30m',
                style: AppTheme.sectionTitleStyle.copyWith(fontSize: 22),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: AppTheme.fieldBorderColor, height: 1),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildSummaryMetric(
                  label: 'Sleep Quality',
                  value: 'Good',
                ),
              ),
              Expanded(
                child: _buildSummaryMetric(
                  label: 'Bedtime',
                  value: '10:30 PM',
                ),
              ),
              Expanded(
                child: _buildSummaryMetric(
                  label: 'Wake-up Time',
                  value: '6:00 AM',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryMetric({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.bodyStyle.copyWith(fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTheme.featureTitleStyle.copyWith(fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildStatisticCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.iconBackgroundColor,
        borderRadius: AppTheme.standardBorderRadius,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primaryColor, size: 22),
          const SizedBox(height: 14),
          Text(
            label,
            style: AppTheme.bodyStyle.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTheme.featureTitleStyle.copyWith(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.iconBackgroundColor,
        borderRadius: AppTheme.standardBorderRadius,
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildScheduleItem(
              icon: Icons.bedtime_rounded,
              label: 'Bedtime',
              value: '10:30 PM',
            ),
          ),
          Container(
            width: 1,
            height: 48,
            color: AppTheme.fieldBorderColor,
          ),
          Expanded(
            child: _buildScheduleItem(
              icon: Icons.wb_sunny_outlined,
              label: 'Wake-up',
              value: '6:00 AM',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 24),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTheme.bodyStyle.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTheme.featureTitleStyle.copyWith(fontSize: 15),
            ),
          ],
        ),
      ],
    );
  }
}
