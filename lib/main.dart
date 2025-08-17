import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

//Hello Mr.Mohammed the Ai did help me some 
void main() => runApp(const CharityApp());

class CharityApp extends StatelessWidget {
  const CharityApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeScreen()),
        GoRoute(
          path: '/campaign/:id',
          builder: (_, s) => CampaignScreen(id: s.pathParameters['id']!),
        ),
      ],
    );

    final baseLight = ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFFB0004D), // لون براند (وردي يميل للأرجواني)
      textTheme: GoogleFonts.cairoTextTheme(),
    );

    final baseDark = ThemeData.dark(useMaterial3: true).copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFFB0004D),
        brightness: Brightness.dark,
      ),
      textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme),
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: baseLight,
      darkTheme: baseDark,
      themeMode: ThemeMode.system,

      
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('ar'), Locale('en')],
      locale: const Locale('ar'),
      builder: (ctx, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),

      routerConfig: router,
    );
  }
}

class CampaignItem {
  final String id, title, subtitle, heroImage, country;
  final int target, raised;
  const CampaignItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.heroImage,
    required this.country,
    required this.target,
    required this.raised,
  });
}

class CountryItem {
  final String name, flagUrl;
  const CountryItem(this.name, this.flagUrl);
}

final campaigns = <CampaignItem>[
  CampaignItem(
    id: 'gaza',
    title: 'لبية غزة',
    subtitle: 'معاً نعيد الأمل لأهلنا',
    heroImage: 'https://images.unsplash.com/photo-1526253038957-bce54e05968e?w=1200',
    country: 'فلسطين',
    target: 200000,
    raised: 124400,
  ),
  CampaignItem(
    id: 'life',
    title: 'وحياة',
    subtitle: 'دعم الأمهات والأطفال',
    heroImage: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=1200',
    country: 'اليمن',
    target: 150000,
    raised: 82000,
  ),
  CampaignItem(
    id: 'winter',
    title: 'دفء الشتاء',
    subtitle: 'بطانيات ووقود للتدفئة',
    heroImage: 'https://images.unsplash.com/photo-1483721310020-03333e577078?w=1200',
    country: 'سوريا',
    target: 100000,
    raised: 32000,
  ),
  CampaignItem(
    id: 'water',
    title: 'سقيا الماء',
    subtitle: 'حفر آبار في القرى النائية',
    heroImage: 'https://images.unsplash.com/photo-1508873699372-7aeab60b44ab?w=1200',
    country: 'النيجر',
    target: 120000,
    raised: 54000,
  ),
  CampaignItem(
    id: 'orphans',
    title: 'كفالة الأيتام',
    subtitle: 'تعليم ورعاية صحية',
    heroImage: 'https://images.unsplash.com/photo-1509099836639-18ba1795216d?w=1200',
    country: 'السودان',
    target: 90000,
    raised: 41000,
  ),

  CampaignItem(
    id: 'health',
    title: 'قوافل طبية',
    subtitle: 'عمليات وجراحات عاجلة',
    heroImage: 'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=1200',
    country: 'فلسطين',
    target: 130000,
    raised: 68000,
  ),
  CampaignItem(
    id: 'food',
    title: 'السلة الغذائية',
    subtitle: 'طعام لآلاف الأسر',
    heroImage: 'https://images.unsplash.com/photo-1461009683693-342af2f2d6ce?w=1200',
    country: 'اليمن',
    target: 80000,
    raised: 52000,
  ),
];

final countries = [
  const CountryItem('قطر', 'https://flagcdn.com/w80/qa.png'),
  const CountryItem('فلسطين', 'https://flagcdn.com/w80/ps.png'),
  const CountryItem('اليمن', 'https://flagcdn.com/w80/ye.png'),
  const CountryItem('أكثر', 'https://flagcdn.com/w80/un.png'),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: GoRouter.of(context).canPop(),
        leading: GoRouter.of(context).canPop()
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => GoRouter.of(context).pop(),
              )
            : null,
        titleSpacing: 0,
        title: Row(
          children: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            const Spacer(),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                radius: 16,
                child: const Icon(Icons.favorite, size: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          _QuickActionsRow(items: [
            QuickActionItem(
              label: 'علّم القرآن',
              icon: Icons.menu_book_rounded,
              onTap: () => _toast('قريباً: برنامج تعليم القرآن'),
            ),
            QuickActionItem(
              label: 'عمرة الأيتام',
              icon: Icons.volunteer_activism,
              onTap: () => _toast('قريباً: عمرة الأيتام'),
            ),
            QuickActionItem(
              label: 'احسب زكاتك',
              icon: Icons.calculate_outlined,
              onTap: () => _toast('حاسبة الزكاة قريباً'),
            ),
            QuickActionItem(
              label: 'عطاء يؤوي',
              icon: Icons.home_work_outlined,
              onTap: () => _toast('برنامج الإيواء قريباً'),
            ),
          ]),
          const _SectionTitle('الحملات الحالية'),
          const _CampaignsCarousel(),
          const _SectionTitle('تبرع لدولتك المفضلة'),
          SizedBox(
            height: 100,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: countries.length,
              itemBuilder: (_, i) => CountryCard(
                label: countries[i].name,
                flagUrl: countries[i].flagUrl,
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'الملف الشخصي'),
          NavigationDestination(icon: Icon(Icons.favorite_outline), label: 'نبض الخير'),
          NavigationDestination(icon: Icon(Icons.shopping_basket_outlined), label: 'صندوق التبرع'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'مجالات التبرع'),
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'الرئيسية'),
        ],
      ),
    );
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}

class CampaignScreen extends StatelessWidget {
  final String id;
  const CampaignScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final c = campaigns.firstWhere((e) => e.id == id);
    final pct = (c.raised / c.target).clamp(0, 1).toDouble();
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true, 
        leading: GoRouter.of(context).canPop()
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => GoRouter.of(context).pop(),
              )
            : null,
        title: Text(c.title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(c.heroImage, fit: BoxFit.cover, height: 220),
          ),
          const SizedBox(height: 12),
          Text(c.subtitle, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: pct),
          const SizedBox(height: 6),
          Text('${(pct * 100).toStringAsFixed(0)}% ممول • ${c.country}'),
          const SizedBox(height: 16),
          Text(
            'قصة الحملة: نص تعريفي مختصر عن أهداف الحملة وكيفية صرف التبرعات، مع شفافية واضحة.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => showDonateSheet(context, c),
            icon: const Icon(Icons.lock),
            label: const Text('تبرع الآن'),
            style: FilledButton.styleFrom(backgroundColor: cs.primary),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class QuickActionItem {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const QuickActionItem({required this.label, required this.icon, this.onTap});
}

class _QuickActionsRow extends StatelessWidget {
  final List<QuickActionItem> items;
  const _QuickActionsRow({required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: 100,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: item.onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Tooltip(
                  message: item.label,
                  child: Container(
                    width: 64, height: 64,
                    decoration: BoxDecoration(
                      color: cs.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(item.icon, color: cs.onPrimaryContainer),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: 86,
                  child: Text(
                    item.label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CountryCard extends StatelessWidget {
  final String label;
  final String flagUrl;
  const CountryCard({super.key, required this.label, required this.flagUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            flagUrl,
            height: 30,
            errorBuilder: (_, __, ___) => const Icon(Icons.flag),
          ),
          const SizedBox(height: 6),
          Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class CampaignCardLarge extends StatelessWidget {
  final CampaignItem campaign;
  final VoidCallback? onTap;
  const CampaignCardLarge({super.key, required this.campaign, this.onTap});

  @override
  Widget build(BuildContext context) {
    final pct = (campaign.raised / campaign.target).clamp(0, 1).toDouble();
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Ink(
        height: 200,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(campaign.heroImage, fit: BoxFit.cover),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black45, Colors.transparent, Colors.black54],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Align(
                alignment: Alignment.topRight,
                child: Text(
                  campaign.title,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            PositionedDirectional(
              start: 12,
              bottom: 10,
              child: SizedBox(
                width: 130,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LinearProgressIndicator(value: pct, backgroundColor: Colors.white24),
                    const SizedBox(height: 6),
                    Text('${(pct * 100).toStringAsFixed(0)}% ممول',
                        style: const TextStyle(color: Colors.white)),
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


class _CampaignsCarousel extends StatefulWidget {
  const _CampaignsCarousel();
  @override
  State<_CampaignsCarousel> createState() => _CampaignsCarouselState();
}

class _CampaignsCarouselState extends State<_CampaignsCarousel> {
  late final PageController _controller;
  double _page = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.86);
    _controller.addListener(() {
      setState(() => _page = _controller.page ?? 0);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 230,
          child: PageView.builder(
            controller: _controller,
            physics: const BouncingScrollPhysics(),
            itemCount: campaigns.length,
            itemBuilder: (_, i) {
              final scale = (1 - ((_page - i).abs() * 0.08)).clamp(0.9, 1.0);
              return Transform.scale(
                scale: scale,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 12, end: 12),
                  child: CampaignCardLarge(
                    campaign: campaigns[i],
                    onTap: () => GoRouter.of(context).go('/campaign/${campaigns[i].id}'),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(campaigns.length, (i) {
            final selected = (_page.round() == i);
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: selected ? 18 : 6,
              decoration: BoxDecoration(
                color: selected
                    ? Theme.of(context).colorScheme.primary
                    // ignore: deprecated_member_use
                    : Theme.of(context).colorScheme.primary.withOpacity(0.35),
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
      ],
    );
  }
}

Future<void> showDonateSheet(BuildContext context, CampaignItem c) async {
  final presets = [50, 100, 250, 500];
  int selected = presets[1];
  final ctrl = TextEditingController(text: selected.toString());

  await showModalBottomSheet(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => Padding(
      padding: EdgeInsets.only(
        left: 16, right: 16, top: 16,
        bottom: 16 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('التبرع لـ ${c.title}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8, runSpacing: 8,
            children: presets.map((p) {
              return StatefulBuilder(
                builder: (ctx, setLocal) => ChoiceChip(
                  label: Text('$p ر.ق'),
                  selected: selected == p,
                  onSelected: (_) {
                    setLocal(() {});
                    selected = p;
                    ctrl.text = '$p';
                  },
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: ctrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(prefixText: 'ر.ق ', labelText: 'مبلغ آخر'),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تم إضافة ${ctrl.text} ر.ق لسلة التبرع')),
              );
            },
            icon: const Icon(Icons.lock),
            label: const Text('تابع الدفع'),
          ),
        ],
      ),
    ),
  );
}
