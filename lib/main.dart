import 'package:flutter/material.dart';

import 'pages/portfolio_page.dart';
import 'services/contact_service.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Demo stock photos fail softly; keep the debug console clean if any
  // residual image provider still reports a load error.
  final previous = FlutterError.onError;
  FlutterError.onError = (details) {
    final library = details.library ?? '';
    final text = details.exceptionAsString();
    final isImageNoise = library.contains('image resource service') ||
        text.contains('NetworkImageLoadException') ||
        text.contains('HTTP request failed');
    if (isImageNoise) return;
    previous?.call(details);
  };

  runApp(const ZyroAppStudioApp());
}

class ZyroAppStudioApp extends StatelessWidget {
  const ZyroAppStudioApp({
    super.key,
    this.contactService = const MailtoContactService(),
  });

  final ContactService contactService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZYRO APP STUDIO — Building Digital Experiences',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: PortfolioPage(contactService: contactService),
    );
  }
}
