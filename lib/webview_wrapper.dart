// Conditional import
export 'webview_mobile.dart'
    if (dart.library.html) 'webview_stub.dart';
