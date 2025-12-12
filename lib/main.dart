import 'dart:io';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isAndroid) {
    WebViewPlatform.instance;
  }
  runApp(const DekoraciiApp());
}

class DekoraciiApp extends StatelessWidget {
  const DekoraciiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dekoracii',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  final List<String> urls = [
    "https://dekoracii.com/",
    "https://dekoracii.com/izraboteni-modeli/",
    "https://dekoracii.com/hartieni-torti/",
    "https://dekoracii.com/nasiot-tim/",
    "https://dekoracii.com/kontakt/",
  ];

  final List<String> titles = [
    "Почетна",
    "Галерија",
    "Вести",
    "За нас",
    "Контакт",
  ];

  late final List<WebViewController> controllers = List.generate(
    urls.length,
        (i) => WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(urls[i])),
  );

  Future<bool> _handleBack() async {
    final controller = controllers[index];
    if (await controller.canGoBack()) {
      await controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _handleBack,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            titles[index],
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => controllers[index].reload(),
            ),
            IconButton(
              icon: const Icon(Icons.contact_mail_outlined),
              onPressed: () => setState(() => index = 4),
            ),
          ],
        ),
        body: SafeArea(
          child: WebViewWidget(
            controller: controllers[index],
            key: ValueKey(index),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          height: 70,
          selectedIndex: index,
          onDestinationSelected: (i) {
            setState(() => index = i);
          },
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: "Почетна"),
            NavigationDestination(
                icon: Icon(Icons.photo_library_outlined),
                selectedIcon: Icon(Icons.photo_library),
                label: "Галерија"),
            NavigationDestination(
                icon: Icon(Icons.article_outlined),
                selectedIcon: Icon(Icons.article),
                label: "Вести"),
            NavigationDestination(
                icon: Icon(Icons.info_outline),
                selectedIcon: Icon(Icons.info),
                label: "За нас"),
            NavigationDestination(
                icon: Icon(Icons.contact_mail_outlined),
                selectedIcon: Icon(Icons.contact_mail),
                label: "Контакт"),
          ],
        ),
      ),
    );
  }
}
