import 'package:flutter/material.dart';

// Web fallback - shows placeholder
class WebView extends StatelessWidget {
  final String? initialUrl;
  final dynamic javascriptMode;

  const WebView({this.initialUrl, this.javascriptMode, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "WebView is not supported on Web.\nUse the button above to open URL.",
        textAlign: TextAlign.center,
      ),
    );
  }
}

// Fake JavascriptMode class for Web
class JavascriptMode {
  static const unrestricted = null;
}
