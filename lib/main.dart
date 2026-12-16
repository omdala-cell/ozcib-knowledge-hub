import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF7F1D1D),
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
      title: 'OZCIB Knowledge Hub & OZ Ecosystem',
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
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.28),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shield_rounded,
                      size: 44, color: Color(0xFFB91C1C)),
                  SizedBox(height: 2),
                  Text(
                    'OZCIB.LA',
                    style: TextStyle(
                      color: Color(0xFF7F1D1D),
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                      letterSpacing: 1.0,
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
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                'ສູນລວມຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ\n& ເຄືອຂ່າຍ 10 ເວັບໄຊວິຊາການ OZ Ecosystem',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFFEE2E2),
                  fontSize: 13,
                  height: 1.45,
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

// ============================================================================
// DATA MODELS: OZCIB.LA + 10 OZ ECOSYSTEM PORTALS
// ============================================================================

const String kHomeUrl = 'https://sites.google.com/view/ozcib-la/home';

class OzEcosystemSite {
  final String code;
  final String domainLabel;
  final String title;
  final String url;
  final IconData icon;
  final Color accentColor;
  final bool isPrimary;

  const OzEcosystemSite({
    required this.code,
    required this.domainLabel,
    required this.title,
    required this.url,
    required this.icon,
    required this.accentColor,
    this.isPrimary = false,
  });
}

const List<OzEcosystemSite> kOzEcosystemSites = [
  OzEcosystemSite(
    code: 'OZCIB.LA',
    domainLabel: 'ozcib-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
    url: 'https://sites.google.com/view/ozcib-la/home',
    icon: Icons.storage_rounded,
    accentColor: Color(0xFFB91C1C),
    isPrimary: true,
  ),
  OzEcosystemSite(
    code: 'OZBANK.LA',
    domainLabel: 'ozbank',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານການເງິນ-ເງິນຕາ ແລະ ທະນາຄານ',
    url: 'https://sites.google.com/view/ozbank/home',
    icon: Icons.account_balance_rounded,
    accentColor: Color(0xFF1D4ED8),
  ),
  OzEcosystemSite(
    code: 'OZPAY.LA',
    domainLabel: 'ozpay-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານລະບົບການຊຳລະ',
    url: 'https://sites.google.com/view/ozpay-la/home',
    icon: Icons.qr_code_scanner_rounded,
    accentColor: Color(0xFF0369A1),
  ),
  OzEcosystemSite(
    code: 'OZDX.LA',
    domainLabel: 'ozdx-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານການຫັນເປັນດິຈິຕອນ',
    url: 'https://sites.google.com/view/ozdx-la/home',
    icon: Icons.rocket_launch_rounded,
    accentColor: Color(0xFF0F766E),
  ),
  OzEcosystemSite(
    code: 'OZREG.LA',
    domainLabel: 'ozreg-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານນິຕິກຳ',
    url: 'https://sites.google.com/view/ozreg-la/home',
    icon: Icons.gavel_rounded,
    accentColor: Color(0xFF4338CA),
  ),
  OzEcosystemSite(
    code: 'OZDI.LA',
    domainLabel: 'ozdi-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານປະກັນໄພເງິນຝາກ',
    url: 'https://sites.google.com/view/ozdi-la/home',
    icon: Icons.verified_user_rounded,
    accentColor: Color(0xFF15803D),
  ),
  OzEcosystemSite(
    code: 'OZFINMARKET.LA',
    domainLabel: 'ozfinmarket-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານວຽກງານຕະຫຼາດການເງິນ',
    url: 'https://sites.google.com/view/ozfinmarket-la/home',
    icon: Icons.candlestick_chart_rounded,
    accentColor: Color(0xFFB45309),
  ),
  OzEcosystemSite(
    code: 'OZDPI.LA',
    domainLabel: 'ozdpi-la',
    title:
        'ຄວາມຮູ້ວິຊາການ ດ້ານໂຄງລ່າງພື້ນຖານສາທາລະນະດິຈິຕອນ ຮາກຖານສຳຄັນຂອງລັດຖະບານດິຈິຕອນ, ເສດຖະກິດດິຈິຕອນ ແລະ ສັງຄົມດິຈິຕອນ',
    url: 'https://sites.google.com/view/ozdpi-la/home',
    icon: Icons.hub_rounded,
    accentColor: Color(0xFF6D28D9),
  ),
  OzEcosystemSite(
    code: 'OZCYBER.LA',
    domainLabel: 'ozcyber-la',
    title: 'ຄວາມຮູ້ວິຊາການ ດ້ານຄວາມປອດໄພທາງໄຊເບີວຽກງານການເງິນ-ເງິນຕາ',
    url: 'https://sites.google.com/view/ozcyber-la/home',
    icon: Icons.security_rounded,
    accentColor: Color(0xFFBE123C),
  ),
  OzEcosystemSite(
    code: 'OZAML.LA',
    domainLabel: 'ozaml-la',
    title:
        'ຄວາມຮູ້ວິຊາການ ດ້ານຂໍ້ມູນຕ້ານການຟອກເງິນ ແລະ ສະໜອງທຶນໃຫ້ແກ່ການກໍ່ການຮ້າຍ',
    url: 'https://sites.google.com/view/ozaml-la/home',
    icon: Icons.policy_rounded,
    accentColor: Color(0xFF334155),
  ),
];

class SubTopic {
  final String title;
  final String subtitle;
  final String url;
  final String tag;

  const SubTopic({
    required this.title,
    required this.subtitle,
    this.url = kHomeUrl,
    this.tag = '',
  });
}

class KnowledgePillar {
  final String id;
  final String title;
  final String shortTitle;
  final String description;
  final IconData icon;
  final String badgeText;
  final List<SubTopic> subTopics;

  const KnowledgePillar({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.description,
    required this.icon,
    required this.badgeText,
    required this.subTopics,
  });
}

class QaItem {
  final String group;
  final String category;
  final String question;
  final String answer;

  const QaItem({
    required this.group,
    required this.category,
    required this.question,
    required this.answer,
  });
}

class GlossaryItem {
  final String term;
  final String laoTitle;
  final String definition;

  const GlossaryItem({
    required this.term,
    required this.laoTitle,
    required this.definition,
  });
}

const List<KnowledgePillar> kSitePillars = [
  KnowledgePillar(
    id: 'general_cib',
    title: 'ຄວາມຮູ້ທົ່ວໄປ CIB',
    shortTitle: 'ຄວາມຮູ້ທົ່ວໄປ CIB',
    description:
        'ຫຼັກສູດ 7 Days ເຂົ້າໃຈວຽກງານ CIB, ຫຼັກສູດ CIB Professional Certification 12 ໂມດູນ ແລະ ວັດຈະນານຸກົມ CIB Glossary',
    icon: Icons.menu_book_rounded,
    badgeText: '12 ໂມດູນ',
    subTopics: [
      SubTopic(
        title: '7 Days ເຂົ້າໃຈວຽກງານ CIB',
        subtitle: 'ຫຼັກສູດເລັ່ງລັດ 7 ວັນ ເຂົ້າໃຈລະບົບຂໍ້ມູນຂ່າວສານສິນເຊື່ອຢ່າງເປັນລະບົບ',
        tag: '7 DAYS',
      ),
      SubTopic(
        title: 'CIB Professional Certification (12 ໂມດູນ)',
        subtitle: '1. ພື້ນຖານ CIB • 2. ກອບນິຕິກຳ • 3. ການຄຸ້ມຄອງຂໍ້ມູນ • 4. ຄຸນນະພາບຂໍ້ມູນ',
        tag: 'CERTIFICATION',
      ),
      SubTopic(
        title: 'ລະບົບລາຍງານ & ຄະແນນສິນເຊື່ອ (ໂມດູນ 5–8)',
        subtitle: '5. ລະບົບລາຍງານ • 6. Credit Scoring • 7. ຄວາມສ່ຽງຂໍ້ມູນ • 8. CIB Governance',
        tag: 'CERTIFICATION',
      ),
      SubTopic(
        title: 'ຄວາມປອດໄພ, ສິດເຈົ້າຂອງຂໍ້ມູນ & Credit Intelligence (9–12)',
        subtitle: '9. ຄວາມປອດໄພ • 10. ສິດເຈົ້າຂອງຂໍ້ມູນ • 11. ການກວດກາ • 12. Credit Intelligence',
        tag: 'CERTIFICATION',
      ),
      SubTopic(
        title: 'CIB Glossary (ຄຳສັບວິຊາການ)',
        subtitle: 'ລວມຄຳສັບເຕັກນິກ ແລະ ນິຍາມມາດຕະຖານໃນວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
        tag: 'GLOSSARY',
      ),
    ],
  ),
  KnowledgePillar(
    id: 'lao_cib',
    title: 'ວຽກງານສິນເຊື່ອ ສປປ ລາວ',
    shortTitle: 'CIB ສປປ ລາວ',
    description:
        'ກອບນິຕິກຳແຫ່ງຊາດ (ດຳລັດ 224/ນຍ, ຂໍ້ຕົກລົງ 115/ທຫລ), ບໍລິສັດ ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ແຫ່ງ ສປປ ລາວ (LCIC) ແລະ 108 Q&A',
    icon: Icons.account_balance_rounded,
    badgeText: 'LAO PDR',
    subTopics: [
      SubTopic(
        title: 'ດຳລັດ 224/ນຍ',
        subtitle: 'ດຳລັດວ່າດ້ວຍວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ແຫ່ງ ສປປ ລາວ',
        url: 'https://sites.google.com/view/ozreg-la/home',
        tag: 'ນິຕິກຳຫຼັກ',
      ),
      SubTopic(
        title: 'ຂໍ້ຕົກລົງ 115/ທຫລ',
        subtitle: 'ຂໍ້ຕົກລົງວ່າດ້ວຍການຄຸ້ມຄອງ ແລະ ການເຄື່ອນໄຫວວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
        url: 'https://sites.google.com/view/ozreg-la/home',
        tag: 'ທຫລ',
      ),
      SubTopic(
        title: 'ບໍລິສັດ ຂສລ (LCIC)',
        subtitle: 'ໂຄງສ້າງ, ພາລະບົດບາດ ແລະ ການບໍລິການຂອງ ບໍລິສັດ ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ແຫ່ງ ສປປ ລາວ',
        tag: 'LCIC',
      ),
      SubTopic(
        title: '108 Q&A ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ລາວ',
        subtitle: 'ລວມ 108 ຄຳຖາມ-ຄຳຕອບ ກ່ຽວກັບການນຳໃຊ້ ແລະ ລະບຽບການ CIB ໃນ ສປປ ລາວ',
        tag: '108 Q&A',
      ),
    ],
  ),
  KnowledgePillar(
    id: 'asean_cib',
    title: 'ລະບົບຂໍ້ມູນສິນເຊື່ອ ASEAN',
    shortTitle: 'CIB ASEAN',
    description:
        'ສຶກສາລະບົບ Credit Bureau ໃນ 9 ປະເທດອາຊຽນ, ການຈັດອັນດັບ ASEAN Ranking ແລະ 108 Q&A CIB\'s ASEAN',
    icon: Icons.hub_rounded,
    badgeText: '9 ປະເທດ',
    subTopics: [
      SubTopic(
        title: 'ສິງກະໂປ • ມາເລເຊຍ • ໄທ',
        subtitle: 'CBS Singapore, CCRIS/CTOS Malaysia ແລະ NCB Thailand',
        tag: 'ASEAN-3',
      ),
      SubTopic(
        title: 'ອິນໂດເນເຊຍ • ຟີລິບປິນ • ຫວຽດນາມ',
        subtitle: 'SLIK OJK Indonesia, CIC Philippines ແລະ CIC Vietnam',
        tag: 'ASEAN-6',
      ),
      SubTopic(
        title: 'ບຣູນາຍ • ກຳປູເຈຍ • ມຽນມາ',
        subtitle: 'BCBS Brunei, CBC Cambodia ແລະ MMCB Myanmar',
        tag: 'ASEAN-9',
      ),
      SubTopic(
        title: 'ASEAN Ranking',
        subtitle: 'ການປຽບທຽບ ແລະ ຈັດອັນດັບຄວາມເຂັ້ມແຂງຂອງລະບົບຂໍ້ມູນສິນເຊື່ອໃນອາຊຽນ',
        tag: 'RANKING',
      ),
      SubTopic(
        title: '108 Q&A CIB\'s ASEAN',
        subtitle: '108 ຄຳຖາມ-ຄຳຕອບ ກ່ຽວກັບເຄືອຂ່າຍຂໍ້ມູນສິນເຊື່ອອາຊຽນ (ACRN)',
        tag: '108 Q&A',
      ),
    ],
  ),
  KnowledgePillar(
    id: 'global_cib',
    title: 'ລະບົບຂໍ້ມູນສິນເຊື່ອສາກົນ',
    shortTitle: 'CIB ສາກົນ',
    description:
        'ຖອດຖອນບົດຮຽນລະບົບຂໍ້ມູນສິນເຊື່ອຈາກ 9 ມະຫາອຳນາດ ແລະ ພາກພື້ນທົ່ວໂລກ ພ້ອມ 108 Q&A CIB ສາກົນ',
    icon: Icons.public_rounded,
    badgeText: '9 ພາກພື້ນ',
    subTopics: [
      SubTopic(
        title: 'ອາເມລິກາ • ສະຫະພາບເອີຣົບ • ລັດເຊຍ',
        subtitle: 'Equifax/Experian/TransUnion (USA), AnaCredit (EU) ແລະ NBKI (Russia)',
        tag: 'GLOBAL',
      ),
      SubTopic(
        title: 'ສປ ຈີນ • ສສ ເກົາຫຼີ • ຍີ່ປຸ່ນ',
        subtitle: 'PBOC CRC (China), KCB/NICE (Korea) ແລະ CIC/JICC (Japan)',
        tag: 'EAST ASIA',
      ),
      SubTopic(
        title: 'ອິນເດຍ • ບຣາຊິລ • ອາຟຣິກາໃຕ້',
        subtitle: 'TransUnion CIBIL (India), Serasa Experian (Brazil) ແລະ NCR (South Africa)',
        tag: 'BRICS',
      ),
      SubTopic(
        title: '108 Q&A CIB ສາກົນ',
        subtitle: '108 ຄຳຖາມ-ຄຳຕອບ ມາດຕະຖານສາກົນ World Bank / BIS Credit Reporting',
        tag: '108 Q&A',
      ),
    ],
  ),
  KnowledgePillar(
    id: 'cert_12',
    title: 'CIB Professional Certification',
    shortTitle: '12 ໂມດູນວິຊາຊີບ',
    description:
        'ຫຼັກສູດມາດຕະຖານວິຊາຊີບ 12 ໂມດູນ ຕັ້ງແຕ່ພື້ນຖານ CIB ຈົນເຖິງ Credit Intelligence',
    icon: Icons.workspace_premium_rounded,
    badgeText: 'PRO',
    subTopics: [
      SubTopic(title: '1. ພື້ນຖານລະບົບຂໍ້ມູນຂ່າວສານສິນເຊື່ອ', subtitle: 'ໂຄງສ້າງ ແລະ ກົນໄກການເຮັດວຽກຂອງ CIB'),
      SubTopic(title: '2. ກອບນິຕິກຳ CIB', subtitle: 'ກົດໝາຍ, ດຳລັດ ແລະ ລະບຽບການຄຸ້ມຄອງ'),
      SubTopic(title: '3. ການຄຸ້ມຄອງຂໍ້ມູນຂ່າວສານສິນເຊື່ອ', subtitle: 'ການເກັບກຳ, ການສົ່ງ ແລະ ການປັບປຸງຂໍ້ມູນ'),
      SubTopic(title: '4. ຄຸນນະພາບຂໍ້ມູນຂ່າວສານສິນເຊື່ອ', subtitle: 'Data Accuracy, Completeness & Validation'),
      SubTopic(title: '5. ລະບົບລາຍງານຂໍ້ມູນສິນເຊື່ອ', subtitle: 'ໂຄງສ້າງ Credit Report ແລະ ການອ່ານບົດລາຍງານ'),
      SubTopic(title: '6. ລະບົບຄະແນນສິນເຊື່ອ (Credit Scoring)', subtitle: 'ແບບຈຳລອງຄະແນນສິນເຊື່ອ ແລະ ການປະເມີນຄວາມສ່ຽງ'),
      SubTopic(title: '7. ຄວາມສ່ຽງຂໍ້ມູນສິນເຊື່ອ', subtitle: 'Operational, Reputational & Compliance Risk'),
      SubTopic(title: '8. CIB Governance', subtitle: 'ການກຳກັບດູແລກິດຈະການທີ່ດີຂອງອົງກອນ CIB'),
      SubTopic(title: '9. ຄວາມປອດໄພຂໍ້ມູນສິນເຊື່ອ', subtitle: 'Cybersecurity, Encryption & Data Protection', url: 'https://sites.google.com/view/ozcyber-la/home'),
      SubTopic(title: '10. ສິດຂອງເຈົ້າຂອງຂໍ້ມູນສິນເຊື່ອ', subtitle: 'ການກວດສອບປະຫວັດ ແລະ ການຮ້ອງຂໍແກ້ໄຂຂໍ້ມູນ'),
      SubTopic(title: '11. ການກວດກາ ແລະ ກຳກັບດູແລ', subtitle: 'ບົດບາດການກວດກາຂອງທະນາຄານກາງ'),
      SubTopic(title: '12. Credit Intelligence', subtitle: 'ການນຳໃຊ້ Big Data & AI ວິເຄາະຂໍ້ມູນສິນເຊື່ອ'),
    ],
  ),
  KnowledgePillar(
    id: 'legal_standards',
    title: 'ນິຕິກຳ ແລະ ຫຼັກການສາກົນ',
    shortTitle: 'ນິຕິກຳ & ຫຼັກການ',
    description:
        'ສັງລວມດຳລັດ 224/ນຍ, ຂໍ້ຕົກລົງ 115/ທຫລ ແລະ ຫຼັກການສາກົນສຳລັບລະບົບລາຍງານສິນເຊື່ອ',
    icon: Icons.gavel_rounded,
    badgeText: 'LEGAL',
    subTopics: [
      SubTopic(
        title: 'ດຳລັດ 224/ນຍ',
        subtitle: 'ນິຕິກຳລະດັບລັດຖະບານວ່າດ້ວຍວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
        url: 'https://sites.google.com/view/ozreg-la/home',
        tag: 'ສປປ ລາວ',
      ),
      SubTopic(
        title: 'ຂໍ້ຕົກລົງ 115/ທຫລ',
        subtitle: 'ລະບຽບການຄຸ້ມຄອງ ແລະ ການເຄື່ອນໄຫວຂອງ ທະນາຄານແຫ່ງ ສປປ ລາວ',
        url: 'https://sites.google.com/view/ozreg-la/home',
        tag: 'ທຫລ',
      ),
      SubTopic(
        title: 'ເວັບໄຊນິຕິກຳ OZREG.LA',
        subtitle: 'ຄັງຂໍ້ມູນນິຕິກຳການເງິນ-ການທະນາຄານ ແລະ ວິທະຍາສາດ-ເຕັກໂນໂລຊີ',
        url: 'https://sites.google.com/view/ozreg-la/home',
        tag: 'OZREG.LA',
      ),
    ],
  ),
];

const List<String> kSevenDaysPlan = [
  'Day 1: ຄວາມຮູ້ພື້ນຖານ ແລະ ຄວາມສຳຄັນຂອງ CIB ຕໍ່ລະບົບການເງິນ',
  'Day 2: ໂຄງສ້າງການເຮັດວຽກ ລະຫວ່າງ ທະນາຄານກາງ, ສະຖາບັນການເງິນ ແລະ LCIC',
  'Day 3: ກອບນິຕິກຳຫຼັກ (ດຳລັດ 224/ນຍ ແລະ ຂໍ້ຕົກລົງ 115/ທຫລ)',
  'Day 4: ວິທີອ່ານ ແລະ ວິເຄາະບົດລາຍງານສິນເຊື່ອ (Credit Report)',
  'Day 5: ຫຼັກການຄຳນວນຄະແນນສິນເຊື່ອ (Credit Scoring & Rating)',
  'Day 6: ການຄຸ້ມຄອງຄຸນນະພາບຂໍ້ມູນ, ຄວາມປອດໄພ ແລະ ສິດຂອງເຈົ້າຂອງຂໍ້ມູນ',
  'Day 7: ທິດທາງການເຊື່ອມໂຍງ CIB ໃນພາກພື້ນ ASEAN ແລະ ສາກົນ',
];

const List<QaItem> kAllQaItems = [
  QaItem(
    group: 'Lao',
    category: '108 Q&A ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ລາວ',
    question: 'ບໍລິສັດ ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ແຫ່ງ ສປປ ລາວ (LCIC) ມີພາລະບົດບາດຫຼັກແນວໃດ?',
    answer:
        'LCIC ເຮັດໜ້າທີ່ເປັນສູນກາງເກັບກຳ, ສັງລວມ, ປຸງແຕ່ງ ແລະ ສະໜອງຂໍ້ມູນປະຫວັດສິນເຊື່ອຂອງບຸກຄົນ ແລະ ນິຕິບຸກຄົນ ໃຫ້ແກ່ທະນາຄານທຸລະກິດ ແລະ ສະຖາບັນການເງິນສະມາຊິກ ເພື່ອຊ່ວຍຫຼຸດຜ່ອນຄວາມສ່ຽງດ້ານສິນເຊື່ອ ແລະ ສະໜັບສະໜູນການເຂົ້າເຖິງແຫຼ່ງທຶນ.',
  ),
  QaItem(
    group: 'Lao',
    category: '108 Q&A ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ລາວ',
    question: 'ດຳລັດ 224/ນຍ ແລະ ຂໍ້ຕົກລົງ 115/ທຫລ ກຳນົດກ່ຽວກັບຫຍັງ?',
    answer:
        'ເປັນກອບນິຕິກຳຫຼັກທີ່ກຳນົດຫຼັກການ, ລະບຽບການ, ມາດຕະການຄຸ້ມຄອງ, ສິດ ແລະ ພັນທະຂອງຜູ້ໃຫ້ບໍລິການຂໍ້ມູນສິນເຊື່ອ, ສະຖາບັນການເງິນສະມາຊິກ ແລະ ເຈົ້າຂອງຂໍ້ມູນ ໃນ ສປປ ລາວ.',
  ),
  QaItem(
    group: 'Lao',
    category: '108 Q&A ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ລາວ',
    question: 'ເຈົ້າຂອງຂໍ້ມູນສາມາດຂໍກວດສອບປະຫວັດສິນເຊື່ອຂອງຕົນເອງໄດ້ບໍ່?',
    answer:
        'ໄດ້. ຕາມລະບຽບການ, ບຸກຄົນ ຫຼື ນິຕິບຸກຄົນ ມີສິດຮ້ອງຂໍກວດສອບບົດລາຍງານສິນເຊື່ອຂອງຕົນເອງ ແລະ ມີສິດຮ້ອງຂໍໃຫ້ແກ້ໄຂ ຫາກພົບວ່າຂໍ້ມູນບໍ່ຖືກຕ້ອງຕາມຄວາມເປັນຈິງ.',
  ),
  QaItem(
    group: 'ASEAN',
    category: '108 Q&A CIB\'s ASEAN',
    question: 'ລະບົບຂໍ້ມູນສິນເຊື່ອໃນກຸ່ມປະເທດ ASEAN ແບ່ງອອກເປັນຈັກຮູບແບບ?',
    answer:
        'ແບ່ງອອກເປັນ 2 ຮູບແບບຫຼັກຄື: 1. Public Credit Registry (PCR) ທີ່ບໍລິຫານໂດຍທະນາຄານກາງ (ເຊັ່ນ: ມາເລເຊຍ, ອິນໂດເນເຊຍ, ຫວຽດນາມ) ແລະ 2. Private/Joint-Venture Credit Bureau (ເຊັ່ນ: ສິງກະໂປ, ໄທ, ກຳປູເຈຍ, ສປປ ລາວ).',
  ),
  QaItem(
    group: 'ASEAN',
    category: '108 Q&A CIB\'s ASEAN',
    question: 'ASEAN Credit Reporting Network (ACRN) ມີເປົ້າໝາຍຫຍັງ?',
    answer:
        'ເພື່ອສົ່ງເສີມການຮ່ວມມື, ການແລກປ່ຽນບົດຮຽນທາງດ້ານເຕັກນິກ ແລະ ການສ້າງມາດຕະຖານຂໍ້ມູນສິນເຊື່ອໃຫ້ສອດຄ່ອງກັນໃນພາກພື້ນອາຊຽນ ຮອງຮັບການເຊື່ອມໂຍງການຄ້າ ແລະ ການເງິນຂ້າມແດນ.',
  ),
  QaItem(
    group: 'Global',
    category: '108 Q&A CIB ສາກົນ',
    question: 'ຄວາມແຕກຕ່າງລະຫວ່າງ Credit Bureau ແລະ Credit Registry ແມ່ນຫຍັງ?',
    answer:
        'Credit Registry ມັກສ້າງຕັ້ງໂດຍທະນາຄານກາງເພື່ອຈຸດປະສົງການກຳກັບດູແລສະຖຽນລະພາບລະບົບການເງິນ (Supervision), ສ່ວນ Credit Bureau ເນັ້ນການໃຫ້ບໍລິການຂໍ້ມູນລະອຽດ ແລະ Credit Scoring ເພື່ອການຕັດສິນໃຈອະນຸມັດສິນເຊື່ອຂອງສະຖາບັນການເງິນ.',
  ),
  QaItem(
    group: 'Global',
    category: '108 Q&A CIB ສາກົນ',
    question: 'Alternative Data ໃນວຽກງານ Credit Scoring ຍຸກໃໝ່ແມ່ນຫຍັງ?',
    answer:
        'ແມ່ນຂໍ້ມູນທາງເລືອກນອກເໜືອຈາກປະຫວັດເງິນກູ້ທະນາຄານ ເຊັ່ນ: ປະຫວັດການຊຳລະຄ່າໄຟຟ້າ, ນ້ຳປະປາ, ໂທລະສັບ ຫຼື ທຸລະກຳດິຈິຕອນ ເຊິ່ງຊ່ວຍໃຫ້ຜູ້ທີ່ບໍ່ເຄີຍກູ້ຢືມທະນາຄານ (Thin-file) ສາມາດມີຄະແນນສິນເຊື່ອໄດ້.',
  ),
];

const List<GlossaryItem> kGlossaryItems = [
  GlossaryItem(
    term: 'CIB (Credit Information Bureau)',
    laoTitle: 'ອົງກອນຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
    definition:
        'ໜ່ວຍງານທີ່ເກັບກຳ ແລະ ສະໜອງຂໍ້ມູນປະຫວັດສິນເຊື່ອຂອງຜູ້ກູ້ຢືມໃຫ້ແກ່ສະຖາບັນການເງິນສະມາຊິກ.',
  ),
  GlossaryItem(
    term: 'Credit Scoring',
    laoTitle: 'ລະບົບຄະແນນສິນເຊື່ອ',
    definition:
        'ການນຳໃຊ້ແບບຈຳລອງທາງສະຖິຕິ ແລະ AI ຄຳນວນຄະແນນຄວາມໜ້າເຊື່ອຖືໃນການຊຳລະໜີ້ຂອງລູກຄ້າ.',
  ),
  GlossaryItem(
    term: 'DPI (Digital Public Infrastructure)',
    laoTitle: 'ໂຄງລ່າງພື້ນຖານສາທາລະນະດິຈິຕອນ',
    definition:
        'ລະບົບພື້ນຖານຫຼັກຂອງຊາດ ເຊັ່ນ: Digital ID, ລະບົບການຊຳລະດິຈິຕອນ ແລະ ການແລກປ່ຽນຂໍ້ມູນ.',
  ),
  GlossaryItem(
    term: 'AML / CFT',
    laoTitle: 'ການຕ້ານການຟອກເງິນ ແລະ ການສະໜອງທຶນໃຫ້ແກ່ການກໍ່ການຮ້າຍ',
    definition:
        'ມາດຕະການ ແລະ ກົນໄກທາງກົດໝາຍເພື່ອປ້ອງກັນການນຳໃຊ້ລະບົບການເງິນເຂົ້າໃນການຟອກເງິນ.',
  ),
  GlossaryItem(
    term: 'NPL (Non-Performing Loan)',
    laoTitle: 'ໜີ້ທວງຍາກ / ໜີ້ບໍ່ເກີດດອກອອກຜົນ',
    definition:
        'ສິນເຊື່ອທີ່ຜູ້ກູ້ຢືມຄ້າງຊຳລະເງິນຕົ້ນ ຫຼື ດອກເບ້ຍເກີນກຳນົດເວລາຕາມລະບຽບການ (ໂດຍທົ່ວໄປເກີນ 90 ວັນ).',
  ),
];

// ============================================================================
// MAIN SHELL SCREEN
// ============================================================================

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  // 0: 10 ເວັບໄຊ OZ Ecosystem, 1: ຫຼັກສູດ CIB, 2: ໜ້າຫຼັກ, 3: 324 Q&A, 4: ຕິດຕໍ່
  int _selectedIndex = 2;
  String _searchQuery = '';
  final Set<int> _completedDays = {0};
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _openPortalWebView({
    String url = kHomeUrl,
    String title = 'OZCIB.LA Portal',
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PortalWebViewPage(initialUrl: url, pageTitle: title),
      ),
    );
  }

  Future<void> _launchExternal(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildAppDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _buildEcosystemHubPage(),
          _buildCurriculumAndGlossaryPage(),
          _buildHomeDashboard(),
          _buildQaHubPage(),
          _buildContactPage(),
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
              icon: Icons.apps_rounded,
              label: '10 ເວັບໄຊ',
              isActive: _selectedIndex == 0,
              onTap: () => setState(() => _selectedIndex = 0),
            ),
            _buildNavItem(
              icon: Icons.school_rounded,
              label: 'ຫຼັກສູດ',
              isActive: _selectedIndex == 1,
              onTap: () => setState(() => _selectedIndex = 1),
            ),
            const SizedBox(width: 56),
            _buildNavItem(
              icon: Icons.quiz_rounded,
              label: '324 Q&A',
              isActive: _selectedIndex == 3,
              onTap: () => setState(() => _selectedIndex = 3),
            ),
            _buildNavItem(
              icon: Icons.contact_phone_rounded,
              label: 'ຕິດຕໍ່',
              isActive: _selectedIndex == 4,
              onTap: () => setState(() => _selectedIndex = 4),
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

  // ==========================================================================
  // NAVIGATION DRAWER (WITH ALL 10 OZ ECOSYSTEM SITES)
  // ==========================================================================
  Widget _buildAppDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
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
                      color: Color(0xFFB91C1C), size: 30),
                ),
                const SizedBox(height: 12),
                const Text(
                  'THE OZ ECOSYSTEM PORTALS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'ເຊື່ອມຕໍ່ 10 ເວັບໄຊຄວາມຮູ້ວິຊາການຄົບວົງຈອນ',
                  style: TextStyle(color: Color(0xFFFEE2E2), fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: Text(
                    '10 ເວັບໄຊວິຊາການ OZ ECOSYSTEM',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB91C1C),
                    ),
                  ),
                ),
                ...kOzEcosystemSites.map(
                  (site) => ListTile(
                    dense: true,
                    leading: Icon(site.icon, color: site.accentColor, size: 22),
                    title: Text(
                      site.code,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 13.5),
                    ),
                    subtitle: Text(
                      site.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11.5),
                    ),
                    trailing: const Icon(Icons.open_in_new_rounded,
                        size: 16, color: Color(0xFF9CA3AF)),
                    onTap: () {
                      Navigator.pop(context);
                      _openPortalWebView(url: site.url, title: site.code);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================================
  // 0. DEDICATED 10 OZ ECOSYSTEM HUB PAGE (ALL 10 LINKS)
  // ==========================================================================
  Widget _buildEcosystemHubPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB91C1C),
        foregroundColor: Colors.white,
        title: const Text(
          'ເຄືອຂ່າຍ 10 ເວັບໄຊ OZ Ecosystem',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.5),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
        itemCount: kOzEcosystemSites.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.hub_rounded, color: Color(0xFFB91C1C), size: 28),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'ສູນລວມ 10 ເວັບໄຊຄວາມຮູ້ວິຊາການດ້ານການເງິນ, ການທະນາຄານ, ລະບົບຊຳລະ, ດິຈິຕອນ, ນິຕິກຳ, ສິນເຊື່ອ, ປະກັນໄພເງິນຝາກ, ຕະຫຼາດການເງິນ, DPI, ໄຊເບີ ແລະ AML/CFT',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF7F1D1D),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          final site = kOzEcosystemSites[index - 1];
          return Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: () => _openPortalWebView(url: site.url, title: site.code),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: site.isPrimary
                        ? const Color(0xFFB91C1C)
                        : const Color(0xFFE5E7EB),
                    width: site.isPrimary ? 1.5 : 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: site.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(site.icon, color: site.accentColor, size: 26),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: site.accentColor,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  site.code,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              if (site.isPrimary) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF2F2),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'ຫຼັກ',
                                    style: TextStyle(
                                      color: Color(0xFFB91C1C),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            site.title,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF111827),
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            site.url,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: site.accentColor),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================================================
  // 2. HOME DASHBOARD (WITH INTEGRATED 10 OZ ECOSYSTEM PORTALS)
  // ==========================================================================
  Widget _buildHomeDashboard() {
    final filteredPillars = _searchQuery.isEmpty
        ? kSitePillars
        : kSitePillars
            .where((p) =>
                p.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                p.description
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()))
            .toList();

    final filteredSites = _searchQuery.isEmpty
        ? kOzEcosystemSites
        : kOzEcosystemSites
            .where((s) =>
                s.code.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                s.title.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    final double progressPercent = _completedDays.length / kSevenDaysPlan.length;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Red Gradient Header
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
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 22),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.menu_rounded,
                              color: Colors.white, size: 28),
                          onPressed: () =>
                              _scaffoldKey.currentState?.openDrawer(),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'OZCIB.LA & OZ ECOSYSTEM',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'ເປີດໃນ Browser ພາຍນອກ',
                          icon: const Icon(Icons.open_in_new_rounded,
                              color: Colors.white, size: 22),
                          onPressed: () => _launchExternal(kHomeUrl),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.22),
                                blurRadius: 12,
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
                    const SizedBox(height: 16),

                    // Direct Portal Launch Card
                    Material(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        onTap: () => _openPortalWebView(),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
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
                                      'OZCIB.LA GOOGLE SITE PORTAL',
                                      style: TextStyle(
                                        color: Color(0xFFFECACA),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'ເຂົ້າສູ່ເວັບໄຊ OZCIB.LA ໂດຍກົງ',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 42,
                                height: 42,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Color(0xFFB91C1C),
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Quick Impact Stats Strip
                    Row(
                      children: [
                        _buildStatChip('10 Portals', 'OZ Ecosystem'),
                        const SizedBox(width: 8),
                        _buildStatChip('324 Q&A', 'ຄັງຖາມ-ຕອບ'),
                        const SizedBox(width: 8),
                        _buildStatChip('12 ໂມດູນ', 'ຫຼັກສູດວິຊາຊີບ'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Body Content
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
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
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    onChanged: (val) => setState(() => _searchQuery = val),
                    decoration: InputDecoration(
                      hintText: 'ຄົ້ນຫາບົດຮຽນ CIB ຫຼື ເວັບໄຊ OZ Ecosystem...',
                      hintStyle: const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 13.5,
                      ),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: Color(0xFFB91C1C)),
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

                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ໝວດໝູ່ຄວາມຮູ້ຫຼັກ (OZCIB.LA)',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF111827),
                      ),
                    ),
                    Text(
                      'ກົດເພື່ອເບິ່ງຫົວຂໍ້ຍ່ອຍ',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 3x2 Core Grid
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredPillars.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, index) {
                    return _buildPillarCard(filteredPillars[index]);
                  },
                ),

                const SizedBox(height: 16),

                // 324 Q&A Banner
                Material(
                  color: const Color(0xFFB91C1C),
                  borderRadius: BorderRadius.circular(18),
                  elevation: 3,
                  shadowColor: const Color(0xFFB91C1C).withOpacity(0.35),
                  child: InkWell(
                    onTap: () => setState(() => _selectedIndex = 3),
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 15),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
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
                                  'ຄັງຄວາມຮູ້ 324 ຖາມ-ຕອບ (3 x 108 Q&A)',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 3),
                                Text(
                                  '108 Q&A ສປປ ລາວ • 108 Q&A ASEAN • 108 Q&A ສາກົນ',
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

                // ============================================================
                // NEW SECTION: 10 OZ ECOSYSTEM KNOWLEDGE PORTALS
                // ============================================================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ເຄືອຂ່າຍ 10 ເວັບໄຊ OZ Ecosystem',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF111827),
                            ),
                          ),
                          Text(
                            'ເຊື່ອມຕໍ່ຄັງຄວາມຮູ້ວິຊາການຄົບທຸກຂະແໜງການ',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _selectedIndex = 0),
                      child: const Text(
                        'ເບິ່ງທັງໝົດ 10',
                        style: TextStyle(
                          color: Color(0xFFB91C1C),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredSites.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.38,
                  ),
                  itemBuilder: (context, index) {
                    final site = filteredSites[index];
                    return _buildEcosystemMiniCard(site);
                  },
                ),

                const SizedBox(height: 22),

                // Interactive 7 Days CIB Challenge Progress Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFFECACA)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF2F2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.local_fire_department_rounded,
                                color: Color(0xFFB91C1C), size: 22),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  '7 Days Challenge: ເຂົ້າໃຈວຽກງານ CIB',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.5,
                                    color: Color(0xFF111827),
                                  ),
                                ),
                                Text(
                                  'ສຳເລັດແລ້ວ ${_completedDays.length}/7 ມື້ (${(progressPercent * 100).round()}%)',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFB91C1C),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                setState(() => _selectedIndex = 1),
                            child: const Text(
                              'ຮຽນຕໍ່',
                              style: TextStyle(
                                  color: Color(0xFFB91C1C),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progressPercent,
                          minHeight: 8,
                          backgroundColor: const Color(0xFFFEE2E2),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFFB91C1C)),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Quick Country Explorer
                const Text(
                  'ສຳຫຼວດລະບົບ CIB ອາຊຽນ & ສາກົນ',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      '🇱🇦 ສປປ ລາວ (LCIC)',
                      '🇸🇬 ສິງກະໂປ',
                      '🇲🇾 ມາເລເຊຍ',
                      '🇹🇭 ໄທ',
                      '🇻🇳 ຫວຽດນາມ',
                      '🇮🇩 ອິນໂດເນເຊຍ',
                      '🇺🇸 ອາເມລິກາ',
                      '🇨🇳 ສປ ຈີນ',
                      '🇰🇷 ສສ ເກົາຫຼີ',
                      '🇯🇵 ຍີ່ປຸ່ນ',
                      '🇪🇺 ສະຫະພາບເອີຣົບ',
                    ]
                        .map(
                          (country) => Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ActionChip(
                              backgroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFFFECACA)),
                              label: Text(
                                country,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                              onPressed: () => _openPortalWebView(
                                url: kHomeUrl,
                                title: 'ລະບົບ CIB: $country',
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEcosystemMiniCard(OzEcosystemSite site) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _openPortalWebView(url: site.url, title: site.code),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: site.isPrimary
                  ? const Color(0xFFFECACA)
                  : const Color(0xFFE5E7EB),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: site.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(site.icon, color: site.accentColor, size: 20),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: site.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      site.code,
                      style: TextStyle(
                        color: site.accentColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                site.title,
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

  Widget _buildStatChip(String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.18),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFFFEE2E2),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPillarCard(KnowledgePillar pillar) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: () => _openPillarBottomSheet(pillar),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFF3F4F6), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  pillar.badgeText,
                  style: const TextStyle(
                    color: Color(0xFFB91C1C),
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  pillar.icon,
                  color: const Color(0xFFB91C1C),
                  size: 25,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                pillar.shortTitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openPillarBottomSheet(KnowledgePillar pillar) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        minChildSize: 0.45,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(pillar.icon,
                        color: const Color(0xFFB91C1C), size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pillar.title,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF111827),
                          ),
                        ),
                        Text(
                          '${pillar.subTopics.length} ຫົວຂໍ້ຍ່ອຍໃນ OZCIB.LA',
                          style: const TextStyle(
                              fontSize: 12, color: Color(0xFFB91C1C)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                pillar.description,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF4B5563),
                  height: 1.4,
                ),
              ),
              const Divider(height: 22),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: pillar.subTopics.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, idx) {
                    final sub = pillar.subTopics[idx];
                    return Material(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(12),
                      child: ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Color(0xFFE5E7EB)),
                        ),
                        title: Text(
                          sub.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13.5,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Text(
                            sub.subtitle,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios_rounded,
                            size: 15, color: Color(0xFFB91C1C)),
                        onTap: () {
                          Navigator.pop(context);
                          _openPortalWebView(url: sub.url, title: sub.title);
                        },
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB91C1C),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _openPortalWebView(url: kHomeUrl, title: pillar.title);
                  },
                  icon: const Icon(Icons.open_in_browser_rounded),
                  label: const Text(
                    'ເປີດໜ້າເວັບ OZCIB.LA ທັນທີ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================================================
  // 1. CURRICULUM (7 DAYS + 12 MODULES + GLOSSARY)
  // ==========================================================================
  Widget _buildCurriculumAndGlossaryPage() {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFB91C1C),
          foregroundColor: Colors.white,
          title: const Text('ຫຼັກສູດ CIB & Glossary',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFFECACA),
            tabs: [
              Tab(text: '7 Days CIB'),
              Tab(text: '12 ໂມດູນ Pro'),
              Tab(text: 'Glossary'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: kSevenDaysPlan.length,
              itemBuilder: (context, index) {
                final isDone = _completedDays.contains(index);
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: isDone
                          ? const Color(0xFFB91C1C)
                          : const Color(0xFFE5E7EB),
                    ),
                  ),
                  child: CheckboxListTile(
                    activeColor: const Color(0xFFB91C1C),
                    value: isDone,
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          _completedDays.add(index);
                        } else {
                          _completedDays.remove(index);
                        }
                      });
                    },
                    title: Text(
                      kSevenDaysPlan[index],
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.bold,
                        decoration:
                            isDone ? TextDecoration.lineThrough : null,
                        color: isDone
                            ? const Color(0xFF6B7280)
                            : const Color(0xFF111827),
                      ),
                    ),
                    secondary: IconButton(
                      tooltip: 'ເປີດບົດຮຽນໃນເວັບໄຊ',
                      icon: const Icon(Icons.open_in_new_rounded,
                          color: Color(0xFFB91C1C)),
                      onPressed: () => _openPortalWebView(
                          title: '7 Days ເຂົ້າໃຈວຽກງານ CIB'),
                    ),
                  ),
                );
              },
            ),
            ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: kSitePillars[4].subTopics.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final mod = kSitePillars[4].subTopics[index];
                return Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFFEF2F2),
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Color(0xFFB91C1C),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(mod.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 13.5)),
                    subtitle: Text(mod.subtitle,
                        style: const TextStyle(fontSize: 12)),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 15, color: Color(0xFFB91C1C)),
                    onTap: () =>
                        _openPortalWebView(url: mod.url, title: mod.title),
                  ),
                );
              },
            ),
            ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
              itemCount: kGlossaryItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final g = kGlossaryItems[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        g.term,
                        style: const TextStyle(
                          color: Color(0xFFB91C1C),
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        g.laoTitle,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF111827),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        g.definition,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF4B5563),
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================================
  // 3. 324 Q&A HUB (LAO, ASEAN, GLOBAL)
  // ==========================================================================
  Widget _buildQaHubPage() {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFB91C1C),
          foregroundColor: Colors.white,
          title: const Text('ຄັງ 324 ຖາມ-ຕອບ (3 x 108 Q&A)',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFFECACA),
            tabs: [
              Tab(text: '108 Q&A ລາວ'),
              Tab(text: '108 Q&A ASEAN'),
              Tab(text: '108 Q&A ສາກົນ'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildQaListForGroup('Lao', '108 Q&A ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ ລາວ'),
            _buildQaListForGroup('ASEAN', '108 Q&A CIB\'s ASEAN'),
            _buildQaListForGroup('Global', '108 Q&A CIB ສາກົນ'),
          ],
        ),
      ),
    );
  }

  Widget _buildQaListForGroup(String group, String fullTitle) {
    final items = kAllQaItems.where((q) => q.group == group).toList();
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == items.length) {
          return Padding(
            padding: const EdgeInsets.only(top: 10),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB91C1C),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: () =>
                  _openPortalWebView(url: kHomeUrl, title: fullTitle),
              icon: const Icon(Icons.menu_book_rounded),
              label: Text('ອ່ານ $fullTitle ທັງໝົດໃນເວັບໄຊ'),
            ),
          );
        }
        final item = items[index];
        return Card(
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          child: ExpansionTile(
            initiallyExpanded: index == 0,
            iconColor: const Color(0xFFB91C1C),
            title: Text(
              item.question,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF111827),
              ),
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
    );
  }

  // ==========================================================================
  // 4. CONTACT & SOCIAL CHANNELS
  // ==========================================================================
  Widget _buildContactPage() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB91C1C),
        foregroundColor: Colors.white,
        title: const Text('ຕິດຕໍ່ & ຊ່ອງທາງ OZCIB.LA',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 90),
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
                  'ຂໍ້ມູນຂ່າວສານສິນເຊື່ອ OZCIB.LA',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'ແຫຼ່ງຄວາມຮູ້ວິຊາການດ້ານວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ & ເຄືອຂ່າຍ 10 ເວັບໄຊ OZ Ecosystem',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF6B7280), fontSize: 12.5),
                ),
                const SizedBox(height: 18),
                ListTile(
                  leading: const Icon(Icons.language_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('ເວັບໄຊທາງການ OZCIB.LA'),
                  subtitle: const Text(kHomeUrl),
                  onTap: () => _openPortalWebView(),
                ),
                const Divider(),
                ListTile(
                  leading:
                      const Icon(Icons.phone_rounded, color: Color(0xFFB91C1C)),
                  title: const Text('ໂທລະສັບຕິດຕໍ່'),
                  subtitle: const Text('+856 20 2224 2930  |  +856 20 5554 2930'),
                  onTap: () => _launchExternal('tel:+8562022242930'),
                ),
                const Divider(),
                ListTile(
                  leading:
                      const Icon(Icons.email_rounded, color: Color(0xFFB91C1C)),
                  title: const Text('ອີເມວ (E-mail)'),
                  subtitle: const Text('omdala@gmail.com'),
                  onTap: () => _launchExternal('mailto:omdala@gmail.com'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.play_circle_fill_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('YouTube Channel: @omdalazone'),
                  subtitle: const Text('ວິດີໂອຄວາມຮູ້ການເງິນ-ການທະນາຄານ & CIB'),
                  onTap: () =>
                      _launchExternal('https://www.youtube.com/@omdalazone'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.facebook_rounded,
                      color: Color(0xFFB91C1C)),
                  title: const Text('Facebook: OMDALAZONE'),
                  subtitle: const Text('facebook.com/omdalazone'),
                  onTap: () =>
                      _launchExternal('https://www.facebook.com/omdalazone'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// PORTAL IN-APP WEBVIEW (SUPPORTS ALL 10 OZ ECOSYSTEM GOOGLE SITES)
// ============================================================================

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
            // Keep all Google Sites (ozcib-la, ozpay-la, ozbank, ozdx-la, ozreg-la,
            // ozdi-la, ozfinmarket-la, ozdpi-la, ozcyber-la, ozaml-la) inside the app
            if (!request.url.contains('sites.google.com') &&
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

  void _showQuickSiteSwitcher() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'ສະຫຼັບໄປຫາເວັບໄຊອື່ນໃນ OZ Ecosystem',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 320,
              child: ListView.builder(
                itemCount: kOzEcosystemSites.length,
                itemBuilder: (context, idx) {
                  final site = kOzEcosystemSites[idx];
                  return ListTile(
                    dense: true,
                    leading: Icon(site.icon, color: site.accentColor),
                    title: Text(site.code,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(site.title,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.pop(context);
                      _controller.loadRequest(Uri.parse(site.url));
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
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
                'OZ Ecosystem Knowledge Portal',
                style: TextStyle(fontSize: 11, color: Color(0xFFFEE2E2)),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'ສະຫຼັບ 10 ເວັບໄຊ OZ',
              icon: const Icon(Icons.apps_rounded),
              onPressed: _showQuickSiteSwitcher,
            ),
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
