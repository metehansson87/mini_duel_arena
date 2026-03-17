import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:package_info_plus/package_info_plus.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with WidgetsBindingObserver {
  InAppWebViewController? _webViewController;
  bool _isLoading = true;
  String _appVersion = '';

  final InAppWebViewSettings _webViewSettings = InAppWebViewSettings(
    javaScriptEnabled: true,
    mediaPlaybackRequiresUserGesture: false,
    allowsInlineMediaPlayback: true,
    transparentBackground: true,
    supportZoom: false,
    disableHorizontalScroll: false,
    disableVerticalScroll: false,
    useWideViewPort: true,
    loadWithOverviewMode: true,
    domStorageEnabled: true,
    databaseEnabled: true,
    clearCache: false,
    cacheEnabled: true,
    useShouldOverrideUrlLoading: true,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadAppVersion();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _loadAppVersion() async {
    final info = await PackageInfo.fromPlatform();
    setState(() => _appVersion = info.version);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) async {
        // Let the WebView handle back navigation (e.g. going back to menu)
        if (_webViewController != null) {
          final canGoBack = await _webViewController!.canGoBack();
          if (canGoBack) {
            await _webViewController!.goBack();
          }
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0A0A12),
        body: Stack(
          children: [
            // WebView — loads the game
            InAppWebView(
              initialFile: 'web/index.html',
              initialSettings: _webViewSettings,
              onWebViewCreated: (controller) {
                _webViewController = controller;
              },
              onLoadStart: (controller, url) {
                setState(() => _isLoading = true);
              },
              onLoadStop: (controller, url) {
                setState(() => _isLoading = false);
                // Inject version info into the game
                controller.evaluateJavascript(
                  source: "window.appVersion = '$_appVersion';",
                );
              },
              onPermissionRequest: (controller, request) async {
                return PermissionResponse(
                  resources: request.resources,
                  action: PermissionResponseAction.GRANT,
                );
              },
              shouldOverrideUrlLoading: (controller, navigationAction) async {
                // Keep all navigation inside the WebView
                return NavigationActionPolicy.ALLOW;
              },
              onConsoleMessage: (controller, consoleMessage) {
                // Uncomment for debugging:
                // debugPrint('[WebView] ${consoleMessage.message}');
              },
            ),

            // Loading splash — shown while game loads
            if (_isLoading)
              Container(
                color: const Color(0xFF0A0A12),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'MINI\nDUEL\nARENA',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Orbitron',
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFFF0B429),
                          letterSpacing: 4,
                          height: 1.1,
                        ),
                      ),
                      SizedBox(height: 32),
                      SizedBox(
                        width: 32,
                        height: 32,
                        child: CircularProgressIndicator(
                          color: Color(0xFFF0B429),
                          strokeWidth: 2,
                        ),
                      ),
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
