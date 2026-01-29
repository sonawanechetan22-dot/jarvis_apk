import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const JarvisApp());
}

class JarvisApp extends StatelessWidget {
  const JarvisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jarvis APK',
      home: Scaffold(
        appBar: AppBar(title: const Text('Jarvis')),
        body: const SafeArea(
          child: JarvisWebView(),
        ),
      ),
    );
  }
}

class JarvisWebView extends StatefulWidget {
  const JarvisWebView({super.key});

  @override
  State<JarvisWebView> createState() => _JarvisWebViewState();
}

class _JarvisWebViewState extends State<JarvisWebView> {
  @override
  void initState() {
    super.initState();
    // Enable hybrid composition for Android (for webview)
    // only needed for Android 10+
    // WebView.platform = SurfaceAndroidWebView(); // Uncomment if needed
  }

  @override
  Widget build(BuildContext context) {
    return const WebView(
      initialUrl: 'http://YOUR_SERVER_IP:8080', // replace with your Flask URL
      javascriptMode: JavascriptMode.unrestricted,
    );
  }
}
