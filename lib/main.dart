import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF991B1B),
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const OzcibApp());
}

class OzcibApp extends StatelessWidget {
  const OzcibApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OZCIB Knowledge Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB91C1C),
          primary: const Color(0xFFB91C1C),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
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
    Future.delayed(const Duration(milliseconds: 1600), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const MainShellScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF7F1D1D),
              Color(0xFFB91C1C),
              Color(0xFFDC2626),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shield_rounded,
                      size: 42, color: Color(0xFFB91C1C)),
                  SizedBox(height: 2),
                  Text(
                    'OZCIB',
                    style: TextStyle(
                      color: Color(0xFF7F1D1D),
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'OZCIB KNOWLEDGE HUB',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFFEE2E2),
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class KnowledgeCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final String url;
  final bool hasLaoFlagBadge;

  const KnowledgeCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.url,
    this.hasLaoFlagBadge = false,
  });
}

class QaItem {
  final String category;
  final String question;
  final String answer;

  const QaItem({
    required this.category,
    required this.question,
    required this.answer,
  });
}

const String kBaseSiteUrl = 'https://sites.google.com/view/ozcib-la/home';

const List<KnowledgeCategory> kMainCategories = [
  KnowledgeCategory(
    title: 'ຄວາມຮູ້ທົ່ວໄປ CIB',
    subtitle: 'ພື້ນຖານ, ບົດບາດ ແລະ ຄວາມສຳຄັນຂອງລະບົບຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
    icon: Icons.menu_book_rounded,
    url: kBaseSiteUrl,
  ),
  KnowledgeCategory(
    title: 'ລະບົບຂໍ້ມູນສິນເຊື່ອ ASEAN',
    subtitle: 'ການເຊື່ອມໂຍງ ແລະ ແລກປ່ຽນຂໍ້ມູນສິນເຊື່ອໃນພາກພື້ນອາຊຽນ (ACRN)',
    icon: Icons.hub_rounded,
    url: kBaseSiteUrl,
  ),
  KnowledgeCategory(
    title: 'ນິຕິກຳ & ຂໍ້ຕົກລົງ',
    subtitle: 'ດຳລັດ 224/ນຍ, ຂໍ້ຕົກລົງ 115/ທຫລ ແລະ ລະບຽບການກ່ຽວຂ້ອງ',
    icon: Icons.gavel_rounded,
    url: kBaseSiteUrl,
  ),
  KnowledgeCategory(
    title: 'ລະບົບຂໍ້ມູນສິນເຊື່ອສາກົນ',
    subtitle: 'ມາດຕະຖານ Credit Bureau & Credit Registry ໃນລະດັບສາກົນ',
    icon: Icons.public_rounded,
    url: kBaseSiteUrl,
  ),
  KnowledgeCategory(
    title: 'ລະບົບຂໍ້ມູນຂ່າວສານ ຂອງ ສປປ ລາວ',
    subtitle: 'ໂຄງສ້າງການດຳເນີນງານ, ບົດລາຍງານສິນເຊື່ອ ແລະ Credit Scoring ໃນລາວ',
    icon: Icons.storage_rounded,
    url: kBaseSiteUrl,
    hasLaoFlagBadge: true,
  ),
  KnowledgeCategory(
    title: 'ນິຕິກຳ ແລະ ຫຼັກການສາກົນ',
    subtitle: 'General Principles for Credit Reporting (World Bank / BIS)',
    icon: Icons.balance_rounded,
    url: kBaseSiteUrl,
  ),
];

const List<QaItem> kSampleQaItems = [
  QaItem(
    category: 'ຄວາມຮູ້ທົ່ວໄປ CIB',
    question: 'ລະບົບຂໍ້ມູນຂ່າວສານສິນເຊື່ອ (Credit Information Bureau) ແມ່ນຫຍັງ?',
    answer:
        'ແມ່ນໂຄງລ່າງພື້ນຖານທາງການເງິນທີ່ເຮັດໜ້າທີ່ເກັບກຳ, ສັງລວມ, ວິເຄາະ ແລະ ສະໜອງຂໍ້ມູນປະຫວັດສິນເຊື່ອ ແລະ ການຊຳລະໜີ້ຂອງບຸກຄົນ ແລະ ນິຕິບຸກຄົນ ໃຫ້ແກ່ສະຖາບັນການເງິນສະມາຊິກ ເພື່ອປະເມີນຄວາມສ່ຽງກ່ອນອະນຸມັດສິນເຊື່ອ.',
  ),
  QaItem(
    category: 'ນິຕິກຳ & ຂໍ້ຕົກລົງ',
    question: 'ນິຕິກຳຫຼັກທີ່ຄຸ້ມຄອງວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ຢູ່ ສປປ ລາວ ມີຫຍັງແດ່?',
    answer:
        'ປະກອບມີ ດຳລັດວ່າດ້ວຍວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ສະບັບເລກທີ 224/ນຍ ແລະ ຂໍ້ຕົກລົງວ່າດ້ວຍການຄຸ້ມຄອງ ແລະ ການເຄື່ອນໄຫວວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ສະບັບເລກທີ 115/ທຫລ.',
  ),
  QaItem(
    category: 'ລະບົບຂໍ້ມູນຂ່າວສານ ຂອງ ສປປ ລາວ',
    question: 'ຂໍ້ມູນໃນບົດລາຍງານສິນເຊື່ອ (Credit Report) ຖືກເກັບຮັກສາໄວ້ດົນປານໃດ?',
    answer:
        'ປະຫວັດການຊຳລະສິນເຊື່ອຈະຖືກສະແດງຢ້ອນຫຼັງຕາມໄລຍະເວລາທີ່ກຳນົດໄວ້ໃນລະບຽບການ (ໂດຍທົ່ວໄປ 3-5 ປີ ຫຼັງຈາກປິດບັນຊີສິນເຊື່ອ) ເພື່ອໃຫ້ສະຖາບັນການເງິນເຫັນພຶດຕິກຳທາງການເງິນຢ່າງຮອບດ້ານ.',
  ),
  QaItem(
    category: 'ລະບົບຂໍ້ມູນສິນເຊື່ອ ASEAN',
    question: 'ເຄືອຂ່າຍຂໍ້ມູນສິນເຊື່ອອາຊຽນ (ACRN) ມີບົດບາດແນວໃດ?',
    answer:
        'ASEAN Credit Reporting Network (ACRN) ເປັນເວທີຮ່ວມມືລະຫວ່າງບັນດາອົງກອນຂໍ້ມູນຂ່າວສານສິນເຊື່ອໃນປະເທດສະມາຊິກອາຊຽນ ເພື່ອແລກປ່ຽນບົດຮຽນ, ຍົກລະດັບມາດຕະຖານ ແລະ ກຽມຄວາມພ້ອມການເຊື່ອມໂຍງຂໍ້ມູນຂ້າມແດນ.',
  ),
  QaItem(
    category: 'ນິຕິກຳ ແລະ ຫຼັກການສາກົນ',
    question: 'ຫຼັກການສາກົນຂອງທະນາຄານໂລກ (World Bank General Principles) ເນັ້ນໃສ່ຫຍັງ?',
    answer:
        'ເນັ້ນໃສ່ 5 ຫຼັກການສຳຄັນຄື: 1. ຄວາມຖືກຕ້ອງ ແລະ ຄົບຖ້ວນຂອງຂໍ້ມູນ, 2. ຄວາມປອດໄພ ແລະ ປະສິດທິພາບຂອງລະບົບ, 3. ການຄຸ້ມຄອງບໍລິຫານ ແລະ ການບໍລິຫານຄວາມສ່ຽງ, 4. ກອບນິຕິກຳ ແລະ ການປົກປ້ອງສິດຂອງເຈົ້າຂອງຂໍ້ມູນ, 5. ການເຊື່ອມໂຍງຂ້າມແດນ.',
  ),
];

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  // Tabs: 0 = ເວັບໄຊ, 1 = ໝວດໝູ່, 2 = ໜ້າຫຼັກ (Center FAB), 3 = ຖາມ-ຕອບ, 4 = ຕິດຕໍ່
  int _selectedIndex = 2;
  String _searchQuery = '';
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openPortalWebView({String url = kBaseSiteUrl, String title = 'OZCIB.LA Portal'}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PortalWebViewPage(initialUrl: url, pageTitle: title),
      ),
    );
  }

  Future<void> _openExternalUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _onSelectBottomTab(int index) {
    if (index == 0) {
      _openPortalWebView(url: kBaseSiteUrl, title: 'OZCIB.LA Portal');
      return;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildAppDrawer(),
      body: IndexedStack(
        index: _selectedIndex == 0 ? 2 : _selectedIndex,
        children: [
          const SizedBox.shrink(), // index 0 opens WebView directly
          _buildCategoriesPage(), // index 1: ໝວດໝູ່
          _buildHomeDashboard(), // index 2: ໜ້າຫຼັກ
          _buildQaPage(), // index 3: ຖາມ-ຕອບ
          _buildContactPage(), // index 4: ຕິດຕໍ່
        ],
      ),
      floatingActionButton: SizedBox(
        width: 68,
        height: 68,
        child: FloatingActionButton(
          elevation: 6,
          backgroundColor: const Color(0xFFB91C1C),
          shape: const CircleBorder(
            side: BorderSide(color: Colors.white, width: 3),
          ),
          onPressed: () => setState(() => _selectedIndex = 2),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.home_rounded, color: Colors.white, size: 26),
              Text(
                'ໜ້າຫຼັກ',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 14,
        shadowColor: Colors.black26,
        notchMargin: 8,
        shape: const CircularNotchedRectangle(),
        padding: EdgeInsets.zero,
        height: 66,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              icon: Icons.language_rounded,
              label: 'ເວັບໄຊ',
              isActive: false,
              onTap: () => _onSelectBottomTab(0),
            ),
            _buildNavItem(
              icon: Icons.grid_view_rounded,
              label: 'ໝວດໝູ່',
              isActive: _selectedIndex == 1,
              onTap: () => _onSelectBottomTab(1),
            ),
            const SizedBox(width: 56), // Space for center Home button
            _buildNavItem(
              icon: Icons.chat_bubble_rounded,
              label: 'ຖາມ-ຕອບ',
              isActive: _selectedIndex == 3,
              onTap: () => _onSelectBottomTab(3),
            ),
            _buildNavItem(
              icon: Icons.phone_in_talk_rounded,
              label: 'ຕິດຕໍ່',
              isActive: _selectedIndex == 4,
              onTap: () => _onSelectBottomTab(4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final color = isActive ? const Color(0xFFB91C1C) : const Color(0xFF6B7280);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 52, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7F1D1D), Color(0xFFB91C1C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.shield_rounded,
                      color: Color(0xFFB91C1C), size: 32),
                ),
                const SizedBox(height: 14),
                const Text(
                  'OZCIB KNOWLEDGE HUB',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
                  style: TextStyle(color: Color(0xFFFEE2E2), fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                ListTile(
                  leading: const Icon(Icons.open_in_browser_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('ເຂົ້າສູ່ເວັບໄຊ OZCIB.LA ໂດຍກົງ',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  onTap: () {
                    Navigator.pop(context);
                    _openPortalWebView();
                  },
                ),
                const Divider(),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Text(
                    'ໝວດໝູ່ວິຊາການ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ),
                ...kMainCategories.map(
                  (cat) => ListTile(
                    leading: Icon(cat.icon, color: const Color(0xFFB91C1C)),
                    title: Text(cat.title, style: const TextStyle(fontSize: 14)),
                    onTap: () {
                      Navigator.pop(context);
                      _openCategoryDetail(cat);
                    },
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.quiz_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('108 ຖາມ-ຕອບ (Q&A)'),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _selectedIndex = 3);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeDashboard() {
    final filteredCategories = _searchQuery.isEmpty
        ? kMainCategories
        : kMainCategories
            .where((c) =>
                c.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                c.subtitle.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Red Gradient Header with OZCIB.LA Portal Banner
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF7F1D1D),
                  Color(0xFFB91C1C),
                  Color(0xFF991B1B),
                ],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(28),
                bottomRight: Radius.circular(28),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 22),
                child: Column(
                  children: [
                    // Top Action Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.menu_rounded,
                              color: Colors.white, size: 28),
                          onPressed: () =>
                              _scaffoldKey.currentState?.openDrawer(),
                        ),
                        Row(
                          children: [
                            IconButton(
                              tooltip: 'ຄົ້ນຫາ',
                              icon: const Icon(Icons.search_rounded,
                                  color: Colors.white, size: 24),
                              onPressed: () =>
                                  setState(() => _selectedIndex = 3),
                            ),
                            IconButton(
                              tooltip: 'ເປີດໃນ Browser ພາຍນອກ',
                              icon: const Icon(Icons.open_in_new_rounded,
                                  color: Colors.white, size: 22),
                              onPressed: () => _openExternalUrl(kBaseSiteUrl),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Brand Identity Row
                    Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.account_balance_rounded,
                            color: Color(0xFFB91C1C),
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'OZCIB KNOWLEDGE HUB',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 19,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
                                style: TextStyle(
                                  color: Color(0xFFFEE2E2),
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    // OZCIB.LA PORTAL Direct Card
                    Material(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        onTap: () => _openPortalWebView(),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.28),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'OZCIB.LA PORTAL',
                                      style: TextStyle(
                                        color: Color(0xFFFECACA),
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.1,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'ເຂົ້າສູ່ເວັບໄຊໂດຍກົງ',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.22),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Carousel Indicator Dots
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 22,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 6,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 6,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main Content Area
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: 'ຄົ້ນຫາຄວາມຮູ້ວິຊາການ...',
                      hintStyle: const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: Color(0xFF9CA3AF)),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded, size: 18),
                              onPressed: () =>
                                  setState(() => _searchQuery = ''),
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                const Text(
                  'ໝວດໝູ່ຫຼັກ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 12),

                // 3-Column Grid for the 6 Core Categories
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredCategories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.86,
                  ),
                  itemBuilder: (context, index) {
                    final cat = filteredCategories[index];
                    return _buildCategoryCard(cat);
                  },
                ),

                const SizedBox(height: 16),

                // Full-width Red Banner Button: 108 ຖາມ-ຕອບ (Q&A)
                Material(
                  color: const Color(0xFFB91C1C),
                  borderRadius: BorderRadius.circular(18),
                  elevation: 3,
                  shadowColor: const Color(0xFFB91C1C).withValues(alpha: 0.35),
                  child: InkWell(
                    onTap: () => setState(() => _selectedIndex = 3),
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 16),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.question_answer_rounded,
                              color: Color(0xFFB91C1C),
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '108 ຖາມ-ຕອບ (Q&A)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'ລວມຄຳຖາມ-ຄຳຕອບວິຊາການ CIB ຄົບຖ້ວນ',
                                  style: TextStyle(
                                    color: Color(0xFFFEE2E2),
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded,
                              color: Colors.white, size: 26),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ຂ່າວສານ & ອັບເດດ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _openPortalWebView(),
                      child: const Text(
                        'ເບິ່ງທັງໝົດ',
                        style: TextStyle(
                          color: Color(0xFFB91C1C),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // News & Updates Card
                _buildNewsCard(
                  title: 'ສູນລວມຄວາມຮູ້ວິຊາການດ້ານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ OZCIB.LA',
                  subtitle:
                      'ອັບເດດບົດຄວາມວິຊາການ, ນິຕິກຳ ແລະ ມາດຕະຖານສາກົນກ່ຽວກັບ Credit Reporting ຢ່າງຕໍ່ເນື່ອງ',
                  tag: 'OZCIB PORTAL',
                ),
                const SizedBox(height: 10),
                _buildNewsCard(
                  title: 'ລະບົບການປະເມີນຄະແນນສິນເຊື່ອ (Credit Scoring)',
                  subtitle:
                      'ສຶກສາຫຼັກການວິເຄາະພຶດຕິກຳການຊຳລະໜີ້ ແລະ ການຍົກລະດັບການເຂົ້າເຖິງແຫຼ່ງທຶນ',
                  tag: 'ວິຊາການ',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(KnowledgeCategory cat) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _openCategoryDetail(cat),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF3F4F6), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      cat.icon,
                      color: const Color(0xFFB91C1C),
                      size: 28,
                    ),
                  ),
                  if (cat.hasLaoFlagBadge)
                    Positioned(
                      right: -4,
                      bottom: -4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E3A8A),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: const Text(
                          'LA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                cat.title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard({
    required String title,
    required String subtitle,
    required String tag,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _openPortalWebView(),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFEE2E2), Color(0xFFFECACA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.article_rounded,
                  color: Color(0xFFB91C1C),
                  size: 30,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          color: Color(0xFFB91C1C),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openCategoryDetail(KnowledgeCategory cat) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(cat.icon,
                      color: const Color(0xFFB91C1C), size: 28),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    cat.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              cat.subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF4B5563),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB91C1C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  _openPortalWebView(url: cat.url, title: cat.title);
                },
                icon: const Icon(Icons.open_in_browser_rounded),
                label: const Text(
                  'ເປີດອ່ານເນື້ອໃນໃນເວັບໄຊ OZCIB.LA',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB91C1C),
        foregroundColor: Colors.white,
        title: const Text('ໝວດໝູ່ຄວາມຮູ້ທັງໝົດ',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: kMainCategories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final cat = kMainCategories[index];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFFE5E7EB)),
              ),
              leading: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(cat.icon, color: const Color(0xFFB91C1C)),
              ),
              title: Text(cat.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(cat.subtitle,
                    style: const TextStyle(fontSize: 12)),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: Color(0xFFB91C1C)),
              onTap: () => _openPortalWebView(url: cat.url, title: cat.title),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQaPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB91C1C),
        foregroundColor: Colors.white,
        title: const Text('108 ຖາມ-ຕອບ (Q&A)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
        actions: [
          TextButton.icon(
            onPressed: () => _openPortalWebView(
                url: kBaseSiteUrl, title: '108 ຖາມ-ຕອບ ສະບັບເຕັມ'),
            icon: const Icon(Icons.open_in_new_rounded,
                color: Colors.white, size: 18),
            label: const Text('ສະບັບເຕັມ',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        itemCount: kSampleQaItems.length + 1,
        itemBuilder: (context, index) {
          if (index == kSampleQaItems.length) {
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB91C1C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => _openPortalWebView(
                    url: kBaseSiteUrl, title: '108 ຖາມ-ຕອບ ໃນເວັບໄຊ'),
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('ອ່ານ 108 ຖາມ-ຕອບ ທັງໝົດໃນ OZCIB.LA'),
              ),
            );
          }
          final item = kSampleQaItems[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            child: ExpansionTile(
              iconColor: const Color(0xFFB91C1C),
              title: Text(
                item.question,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF111827),
                ),
              ),
              subtitle: Text(
                item.category,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFFB91C1C)),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Text(
                    item.answer,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF374151),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB91C1C),
        foregroundColor: Colors.white,
        title: const Text('ຂໍ້ມູນການຕິດຕໍ່ & Portal',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 90),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFEE2E2)),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: const BoxDecoration(
                    color: Color(0xFFFEF2F2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.shield_rounded,
                      color: Color(0xFFB91C1C), size: 42),
                ),
                const SizedBox(height: 12),
                const Text(
                  'OZCIB Knowledge Hub',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: const Icon(Icons.language_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('ເວັບໄຊທາງການ (Google Site)'),
                  subtitle: const Text(kBaseSiteUrl),
                  onTap: () => _openPortalWebView(),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.open_in_new_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('ເປີດຜ່ານ Chrome / Browser ພາຍນອກ'),
                  onTap: () => _openExternalUrl(kBaseSiteUrl),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PortalWebViewPage extends StatefulWidget {
  final String initialUrl;
  final String pageTitle;

  const PortalWebViewPage({
    super.key,
    required this.initialUrl,
    required this.pageTitle,
  });

  @override
  State<PortalWebViewPage> createState() => _PortalWebViewPageState();
}

class _PortalWebViewPageState extends State<PortalWebViewPage> {
  late final WebViewController _controller;
  int _loadingProgress = 0;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (mounted) {
              setState(() => _loadingProgress = progress);
            }
          },
          onPageStarted: (String url) {
            if (mounted) {
              setState(() {
                _hasError = false;
                _loadingProgress = 10;
              });
            }
          },
          onPageFinished: (String url) {
            if (mounted) {
              setState(() => _loadingProgress = 100);
            }
          },
          onWebResourceError: (WebResourceError error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() => _hasError = true);
            }
          },
          onNavigationRequest: (NavigationRequest request) async {
            final uri = Uri.parse(request.url);
            if (!request.url.contains('sites.google.com/view/ozcib-la') &&
                !request.url.contains('google.com')) {
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
                return NavigationDecision.prevent;
              }
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.initialUrl));
  }

  Future<void> _openExternalBrowser() async {
    final currentUrl = await _controller.currentUrl() ?? widget.initialUrl;
    final uri = Uri.parse(currentUrl);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        if (await _controller.canGoBack()) {
          await _controller.goBack();
        } else if (mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFB91C1C),
          foregroundColor: Colors.white,
          elevation: 0,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.pageTitle,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
              const Text(
                'OZCIB.LA Portal',
                style: TextStyle(fontSize: 11, color: Color(0xFFFEE2E2)),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'ໂຫຼດໃໝ່',
              icon: const Icon(Icons.refresh_rounded),
              onPressed: () => _controller.reload(),
            ),
            IconButton(
              tooltip: 'ເປີດໃນ Browser',
              icon: const Icon(Icons.open_in_new_rounded),
              onPressed: _openExternalBrowser,
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(3),
            child: _loadingProgress < 100
                ? LinearProgressIndicator(
                    value: _loadingProgress / 100.0,
                    backgroundColor: const Color(0xFF7F1D1D),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 3,
                  )
                : const SizedBox(height: 3),
          ),
        ),
        body: _hasError
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.wifi_off_rounded,
                          size: 64, color: Color(0xFFB91C1C)),
                      const SizedBox(height: 16),
                      const Text(
                        'ບໍ່ສາມາດເຊື່ອມຕໍ່ອິນເຕີເນັດໄດ້',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'ກະລຸນາກວດສອບການເຊື່ອມຕໍ່ເຄືອຂ່າຍ ແລ້ວກົດລອງໃໝ່ອີກຄັ້ງ',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF6B7280)),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFB91C1C),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() => _hasError = false);
                          _controller.reload();
                        },
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('ລອງໃໝ່ອີກຄັ້ງ'),
                      ),
                    ],
                  ),
                ),
              )
            : WebViewWidget(controller: _controller),
      ),
    );
  }
}
Analyzing
