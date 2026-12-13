import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

void main() {
  if (kIsWeb) {
    ui_web.platformViewRegistry.registerViewFactory(
      'wasl-iframe',
      (int viewId) => html.IFrameElement()
        ..src = 'https://wasl-almadina.com'
        ..style.border = '0'
        ..style.width = '100%'
        ..style.height = '100%',
    );
  }
  runApp(const WaslApp());
}

class WaslApp extends StatelessWidget {
  const WaslApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const WebPage(),
    );
  }
}

class WebPage extends StatefulWidget {
  const WebPage({super.key});
  @override
  State<WebPage> createState() => _WebPageState();
}

class _WebPageState extends State<WebPage> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..loadRequest(Uri.parse('https://wasl-almadina.com'));
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return const Scaffold(
        body: SafeArea(
          child: HtmlElementView(viewType: 'wasl-iframe'),
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}