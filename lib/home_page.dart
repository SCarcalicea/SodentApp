import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

_launchURL(String url) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

class _MyHomePageState extends State<MyHomePage> {

  WebViewController controller = WebViewController()
    ..setJavaScriptMode(JavaScriptMode.unrestricted)
    ..canGoBack()
    ..canGoForward()
    ..setBackgroundColor(const Color(0x00000000))
    ..setNavigationDelegate(
      NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) async {

            if (request.url.startsWith('https://wa.me/')) {
              print('blocking navigation to $request}');
              await _launchURL(request.url);
              return NavigationDecision.prevent;
            } else if (request.url.startsWith('tel:')) {
              print('blocking navigation to $request}');
              await _launchURL(request.url);
              return NavigationDecision.prevent;
            }

            print('allowing navigation to $request');
            return NavigationDecision.navigate;
          }
      ),
    )
    ..loadRequest(Uri.parse('https://sodent.ro/login'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: WebViewWidget(
          controller: controller,
        )
    );
  }
}