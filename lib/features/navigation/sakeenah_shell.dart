import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class SakeenahShell extends StatefulWidget {
  const SakeenahShell({super.key});

  @override
  State<SakeenahShell> createState() => _SakeenahShellState();
}

class _SakeenahShellState extends State<SakeenahShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
    NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'القرآن'),
    NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'القبلة'),
    NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'الأذكار'),
    NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome), label: 'المساعد'),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _HomePage(),
      const _PlaceholderPage(title: 'القرآن الكريم', subtitle: 'المصحف والفهرس والختمة', icon: Icons.menu_book),
      const _PlaceholderPage(title: 'اتجاه القبلة', subtitle: 'سيتم ربط بوصلة الهاتف ومستشعراته في مرحلة القبلة', icon: Icons.explore),
      const _PlaceholderPage(title: 'الأذكار', subtitle: 'أذكار الصباح والمساء والمسبحة', icon: Icons.favorite),
      const _PlaceholderPage(title: 'المساعد الإسلامي', subtitle: 'إجابات موثقة من مصادر موثوقة', icon: Icons.auto_awesome),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: IndexedStack(index: _selectedIndex, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          destinations: _destinations,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('السلام عليكم ورحمة الله', style: TextStyle(fontSize: 14, color: AppColors.muted)),
                  SizedBox(height: 5),
                  Text('أهلاً بك في سكينة', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
                ],
              ),
            ),
            IconButton(
              tooltip: 'الإعدادات',
              onPressed: () => _showMessage(context, 'ستتوفر الإعدادات في مرحلة الملف الشخصي.'),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const _PrayerHeroCard(),
        const SizedBox(height: 22),
        const Text('مواقيت الصلاة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        const _PrayerTimesCard(),
        const SizedBox(height: 22),
        const Text('رفيق عبادتك اليومي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _QuickAction(icon: Icons.menu_book, title: 'ورد القرآن', subtitle: 'تابع قراءتك', onTap: () => _showMessage(context, 'قسم القرآن قيد البناء.'))),
            const SizedBox(width: 12),
            Expanded(child: _QuickAction(icon: Icons.wb_twilight, title: 'أذكار اليوم', subtitle: 'ابدأ بالذكر', onTap: () => _showMessage(context, 'قسم الأذكار قيد البناء.'))),
          ],
        ),
        const SizedBox(height: 12),
        const _VerseCard(),
      ],
    );
  }
}

class _PrayerHeroCard extends StatelessWidget {
  const _PrayerHeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [AppColors.emeraldSoft, AppColors.emerald],
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on_outlined, color: AppColors.gold, size: 17),
              SizedBox(width: 5),
              Text('حدد مدينتك لعرض المواقيت الدقيقة', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
          SizedBox(height: 22),
          Text('الصلاة القادمة', style: TextStyle(color: Colors.white70, fontSize: 14)),
          SizedBox(height: 5),
          Text('سيتم تحديدها حسب موقعك', style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
          SizedBox(height: 12),
          Text('اضبط الموقع وطريقة الحساب لبدء متابعة مواقيت الصلاة.', style: TextStyle(color: Colors.white70, height: 1.5, fontSize: 12)),
        ],
      ),
    );
  }
}

class _PrayerTimesCard extends StatelessWidget {
  const _PrayerTimesCard();

  @override
  Widget build(BuildContext context) {
    const prayers = ['الفجر', 'الشروق', 'الظهر', 'العصر', 'المغرب', 'العشاء'];
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            for (final prayer in prayers)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: const Icon(Icons.access_time, color: AppColors.gold),
                title: Text(prayer, style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: const Text('— —', style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w700)),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.gold, size: 25),
              const SizedBox(height: 14),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

class _VerseCard extends StatelessWidget {
  const _VerseCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.25)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('آية اليوم', style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.emerald)),
          SizedBox(height: 10),
          Text('﴿ أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ ﴾', textAlign: TextAlign.center, style: TextStyle(fontSize: 19, height: 1.8, fontWeight: FontWeight.w700)),
          SizedBox(height: 7),
          Text('سورة الرعد · ٢٨', style: TextStyle(fontSize: 11, color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title, required this.subtitle, required this.icon});
  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 54, color: AppColors.gold),
            const SizedBox(height: 18),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 16),
            const Text('سيتم تنفيذ هذه الوظيفة وربطها في مراحل التطوير التالية.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
