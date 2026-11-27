import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class SakeenahShell extends StatefulWidget {
  const SakeenahShell({super.key});

  @override
  State<SakeenahShell> createState() => _SakeenahShellState();
}

class _SakeenahShellState extends State<SakeenahShell> {
  int _selectedIndex = 0;

  static const _items = [
    (Icons.home_rounded, 'الرئيسية'),
    (Icons.menu_book_rounded, 'القرآن'),
    (Icons.explore_rounded, 'القبلة'),
    (Icons.favorite_rounded, 'الأذكار'),
    (Icons.auto_awesome_rounded, 'المساعد'),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const _HomePage(),
      const _PlaceholderPage(title: 'القرآن الكريم', subtitle: 'المصحف والفهرس والختمة', icon: Icons.menu_book_rounded),
      const _PlaceholderPage(title: 'اتجاه القبلة', subtitle: 'سيتم ربط بوصلة الهاتف ومستشعراته في مرحلة القبلة', icon: Icons.explore_rounded),
      const _PlaceholderPage(title: 'الأذكار', subtitle: 'أذكار الصباح والمساء والمسبحة', icon: Icons.favorite_rounded),
      const _PlaceholderPage(title: 'المساعد الإسلامي', subtitle: 'إجابات موثقة من مصادر موثوقة', icon: Icons.auto_awesome_rounded),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: IndexedStack(index: _selectedIndex, children: pages)),
        bottomNavigationBar: _LuxuryNavigationBar(
          selectedIndex: _selectedIndex,
          items: _items,
          onSelected: (index) => setState(() => _selectedIndex = index),
        ),
      ),
    );
  }
}

class _LuxuryNavigationBar extends StatelessWidget {
  const _LuxuryNavigationBar({
    required this.selectedIndex,
    required this.items,
    required this.onSelected,
  });

  final int selectedIndex;
  final List<(IconData, String)> items;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 9, 8, 8),
      decoration: BoxDecoration(
        color: dark ? const Color(0xFF101916) : Colors.white,
        border: Border(top: BorderSide(color: AppColors.gold.withValues(alpha: 0.12))),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++)
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => onSelected(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: BoxDecoration(
                    color: selectedIndex == i
                        ? AppColors.emeraldSoft.withValues(alpha: dark ? 0.48 : 0.10)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(items[i].$1, size: 22,
                          color: selectedIndex == i ? AppColors.gold : AppColors.muted),
                      const SizedBox(height: 5),
                      Text(items[i].$2,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: selectedIndex == i ? FontWeight.w800 : FontWeight.w500,
                            color: selectedIndex == i
                                ? (dark ? Colors.white : AppColors.emerald)
                                : AppColors.muted,
                          )),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final foreground = dark ? const Color(0xFFF4F1E9) : AppColors.charcoal;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('السلام عليكم ورحمة الله',
                      style: TextStyle(fontSize: 13, color: AppColors.muted, height: 1.5)),
                  const SizedBox(height: 3),
                  Text('أهلاً بك في سكينة',
                      style: TextStyle(fontSize: 22, height: 1.3, fontWeight: FontWeight.w800, color: foreground)),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold.withValues(alpha: 0.45)),
              ),
              child: IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'الإعدادات',
                onPressed: () => _showMessage(context, 'ستتوفر الإعدادات في مرحلة الملف الشخصي.'),
                icon: const Icon(Icons.tune_rounded, size: 21),
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const _PrayerHeroCard(),
        const SizedBox(height: 25),
        _SectionHeading(title: 'مواقيت الصلاة', action: 'عرض الكل'),
        const SizedBox(height: 11),
        const _PrayerTimesCard(),
        const SizedBox(height: 25),
        const _SectionHeading(title: 'مساحتك اليومية'),
        const SizedBox(height: 11),
        Row(
          children: [
            Expanded(child: _QuickAction(
              icon: Icons.menu_book_rounded,
              title: 'ورد القرآن',
              subtitle: 'تابع رحلتك مع القرآن',
              onTap: () => _showMessage(context, 'قسم القرآن قيد البناء.'),
            )),
            const SizedBox(width: 10),
            Expanded(child: _QuickAction(
              icon: Icons.spa_rounded,
              title: 'أذكار اليوم',
              subtitle: 'لحظات من السكينة',
              onTap: () => _showMessage(context, 'قسم الأذكار قيد البناء.'),
            )),
          ],
        ),
        const SizedBox(height: 12),
        const _VerseCard(),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, this.action});
  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
        if (action != null)
          Text(action!, style: const TextStyle(fontSize: 11, color: AppColors.gold, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _PrayerHeroCard extends StatelessWidget {
  const _PrayerHeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF1B5748), Color(0xFF092F27), Color(0xFF08251F)],
        ),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(color: AppColors.emerald.withValues(alpha: 0.22), blurRadius: 22, offset: const Offset(0, 10)),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: -8,
            bottom: -22,
            child: Icon(Icons.mosque_rounded, size: 112, color: Colors.white.withValues(alpha: 0.055)),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: AppColors.gold, size: 17),
                  const SizedBox(width: 5),
                  const Expanded(child: Text('الموقع غير محدد', style: TextStyle(color: Colors.white70, fontSize: 12))),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text('مواقيت الصلاة', style: TextStyle(color: Color(0xFFE5C98D), fontSize: 10, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 21),
              const Text('الصلاة القادمة', style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 6),
              const Text('بانتظار تحديد موقعك', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('فعّل الموقع لعرض المواقيت بدقة حسب مدينتك.',
                  style: TextStyle(color: Colors.white70, height: 1.6, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrayerTimesCard extends StatelessWidget {
  const _PrayerTimesCard();

  @override
  Widget build(BuildContext context) {
    const prayers = [
      ('الفجر', Icons.nights_stay_outlined),
      ('الشروق', Icons.wb_twilight_rounded),
      ('الظهر', Icons.wb_sunny_outlined),
      ('العصر', Icons.sunny_snowing),
      ('المغرب', Icons.wb_twilight_rounded),
      ('العشاء', Icons.nightlight_round),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < prayers.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Row(
                children: [
                  Icon(prayers[i].$2, color: AppColors.gold, size: 19),
                  const SizedBox(width: 12),
                  Expanded(child: Text(prayers[i].$1, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                  const Text('—:—', style: TextStyle(fontSize: 13, letterSpacing: 1.2, color: AppColors.muted, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            if (i != prayers.length - 1)
              Divider(height: 1, color: AppColors.muted.withValues(alpha: 0.13)),
          ],
        ],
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
    return Material(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: AppColors.gold.withValues(alpha: 0.13)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.gold, size: 23),
              const SizedBox(height: 13),
              Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(fontSize: 10, color: AppColors.muted)),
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
      padding: const EdgeInsets.fromLTRB(18, 17, 18, 16),
      decoration: BoxDecoration(
        color: AppColors.gold.withValues(alpha: 0.075),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.25)),
      ),
      child: const Column(
        children: [
          Row(
            children: [
              Icon(Icons.auto_awesome, color: AppColors.gold, size: 16),
              SizedBox(width: 7),
              Text('آية تطمئن قلبك', style: TextStyle(fontSize: 12, color: AppColors.gold, fontWeight: FontWeight.w800)),
            ],
          ),
          SizedBox(height: 12),
          Text('﴿ أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ ﴾',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 17, height: 1.9, fontWeight: FontWeight.w700)),
          SizedBox(height: 7),
          Text('سورة الرعد · ٢٨', style: TextStyle(fontSize: 10, color: AppColors.muted)),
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
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.gold.withValues(alpha: 0.10),
                border: Border.all(color: AppColors.gold.withValues(alpha: 0.25)),
              ),
              child: Icon(icon, size: 38, color: AppColors.gold),
            ),
            const SizedBox(height: 20),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted, height: 1.6)),
            const SizedBox(height: 14),
            const Text('هذه المساحة قيد التطوير.', textAlign: TextAlign.center,
                style: TextStyle(fontSize: 11, color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
