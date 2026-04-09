import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class ZygoteViewer extends StatefulWidget {
  const ZygoteViewer({super.key});

  @override
  State<ZygoteViewer> createState() => _ZygoteViewerState();
}

class _ZygoteViewerState extends State<ZygoteViewer> {
  late final WebViewController _controller;
  bool _isLoading = true;

  // BioDigital Human — esqueleto completo, embed oficial gratuito
  static const String _url =
    'https://human.biodigital.com/viewer/?id=5HPv&ui-anatomy-labels=true&ui-anatomy-descriptions=true&ui-fullscreen=true&ui-tools=true&ui-layers=true&ui-search=true&ui-nav=true&lang=es';

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..addJavaScriptChannel(
        'Flutter',
        onMessageReceived: (msg) => debugPrint('JS: ${msg.message}'),
      )
      ..setUserAgent(
        'Mozilla/5.0 (Linux; Android 12; Pixel 6) '
        'AppleWebKit/537.36 (KHTML, like Gecko) '
        'Chrome/112.0.0.0 Mobile Safari/537.36',
      )
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) => setState(() => _isLoading = true),
        onPageFinished: (_) => setState(() => _isLoading = false),
        onWebResourceError: (e) => debugPrint('Error: ${e.description}'),
      ))
      ..loadRequest(Uri.parse(_url));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (_isLoading)
          Container(
            color: Colors.black,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.blueAccent),
                  SizedBox(height: 16),
                  Text(
                    'Cargando modelo 3D...',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Sistema esquelético humano',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}