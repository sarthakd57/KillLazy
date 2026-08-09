import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize RevenueCat (replace with real API key)
  try {
    await Purchases.setDebugLogsEnabled(true);
    await Purchases.setup("REVENUECAT_PUBLIC_SDK_KEY");
  } catch (_) {}
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KillLazy Prototype',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const platform = MethodChannel('killlazy/channel');
  String _status = 'idle';

  Future<void> _openUsageSettings() async {
    await platform.invokeMethod('openUsageAccessSettings');
  }

  Future<void> _openOverlaySettings() async {
    await platform.invokeMethod('openOverlaySettings');
  }

  Future<void> _openAccessibilitySettings() async {
    await platform.invokeMethod('openAccessibilitySettings');
  }

  Future<void> _showPaywall() async {
    setState(() => _status = 'loading offerings');
    try {
      Offerings offerings = await Purchases.getOfferings();
      final available = offerings.current?.availablePackages ?? [];
      setState(() => _status = 'offerings: ${available.length}');
      // In a real app present the offerings to the user.
    } catch (e) {
      setState(() => _status = 'error fetching offerings');
      // Fallback to platform paywall
      await platform.invokeMethod('showPaywall');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('KillLazy Prototype')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(onPressed: _openUsageSettings, child: Text('Open Usage Access Settings')),
            ElevatedButton(onPressed: _openAccessibilitySettings, child: Text('Open Accessibility Settings')),
            ElevatedButton(onPressed: _openOverlaySettings, child: Text('Open Overlay Settings')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _showPaywall, child: Text('Show Paywall / Offerings')),
            SizedBox(height: 20),
            Text('Status: $_status'),
          ],
        ),
      ),
    );
  }
}
