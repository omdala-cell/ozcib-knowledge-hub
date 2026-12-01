import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFFB91C1C),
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
          seedColor: const Color(0xFFDC2626),
          primary: const Color(0xFFDC2626),
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.white,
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
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const OzcibWebViewScreen()),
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
              Color(0xFF991B1B),
              Color(0xFFDC2626),
              Color(0xFFEF4444),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.account_balance_rounded,
                        size: 40, color: Color(0xFFDC2626)),
                    Text(
                      'OZCIB',
                      style: TextStyle(
                        color: Color(0xFF991B1B),
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'OZCIB Knowledge Hub',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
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

class OzcibWebViewScreen extends StatefulWidget {
  const OzcibWebViewScreen({super.key});

  @override
  State<OzcibWebViewScreen> createState() => _OzcibWebViewScreenState();
}

class _OzcibWebViewScreenState extends State<OzcibWebViewScreen> {
  static const String homeUrl = 'https://sites.google.com/view/ozcib-la/home';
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
              setState(() {
                _loadingProgress = progress;
              });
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
              setState(() {
                _loadingProgress = 100;
              });
            }
          },
          onWebResourceError: (WebResourceError error) {
            if (error.isForMainFrame == true && mounted) {
              setState(() {
                _hasError = true;
              });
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
      ..loadRequest(Uri.parse(homeUrl));
  }

  Future<void> _openExternalBrowser() async {
    final currentUrl = await _controller.currentUrl() ?? homeUrl;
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
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFFDC2626),
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Row(
            children: [
              Icon(Icons.shield_rounded, size: 22),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OZCIB Knowledge Hub',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'ວຽກງານຂໍ້ມູນຂ່າວສານສິນເຊື່ອ',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFFEE2E2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'ໜ້າຫຼັກ',
              icon: const Icon(Icons.home_rounded),
              onPressed: () => _controller.loadRequest(Uri.parse(homeUrl)),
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
                    backgroundColor: const Color(0xFF991B1B),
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
                      const Icon(
                        Icons.wifi_off_rounded,
                        size: 64,
                        color: Color(0xFFDC2626),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'ບໍ່ສາມາດເຊື່ອມຕໍ່ອິນເຕີເນັດໄດ້',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'ກະລຸນາກວດສອບການເຊື່ອມຕໍ່ເຄືອຂ່າຍຂອງທ່ານ ແລ້ວກົດລອງໃໝ່ອີກຄັ້ງ',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Color(0xFF6B7280)),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFDC2626),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 12),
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
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Colors.red.shade100, width: 1),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      if (await _controller.canGoBack()) {
                        await _controller.goBack();
                      }
                    },
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        size: 16, color: Color(0xFFDC2626)),
                    label: const Text('ກັບຄືນ',
                        style: TextStyle(color: Color(0xFFDC2626))),
                  ),
                  TextButton.icon(
                    onPressed: () =>
                        _controller.loadRequest(Uri.parse(homeUrl)),
                    icon: const Icon(Icons.menu_book_rounded,
                        size: 18, color: Color(0xFFDC2626)),
                    label: const Text('OZCIB.LA',
                        style: TextStyle(
                            color: Color(0xFFDC2626),
                            fontWeight: FontWeight.bold)),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      if (await _controller.canGoForward()) {
                        await _controller.goForward();
                      }
                    },
                    icon: const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFDC2626)),
                    label: const Text('ໄປໜ້າ',
                        style: TextStyle(color: Color(0xFFDC2626))),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
