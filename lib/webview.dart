import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';


class WebView extends StatefulWidget {
  const WebView({super.key,required this.uri});
  final Uri uri;
  @override
  State<WebView> createState() => _WebViewState();
}

class _WebViewState extends State<WebView> {
 final  controller = WebViewController()
  ..setJavaScriptMode(JavaScriptMode.unrestricted)
  ..setNavigationDelegate(
  NavigationDelegate(
  onProgress: (int progress) {
  // Update loading bar.
  },
  onPageStarted: (String url) {},
  onPageFinished: (String url) {},
  onHttpError: (HttpResponseError error) {},
  onWebResourceError: (WebResourceError error) {},
  onNavigationRequest: (NavigationRequest request) {
  if (request.url.startsWith('https://www.youtube.com/')) {
  return NavigationDecision.prevent;
  }
  return NavigationDecision.navigate;
  },
  ),
  );

  @override
  Widget build(BuildContext context) {
    controller.loadRequest(widget.uri);
    return Scaffold(
      body: WebViewWidget(controller: controller),
    );
  }
}
