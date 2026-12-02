import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'config/supabase.dart';
import 'pages/splash_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', null);
  await SupabaseConfig.initialize();

  runApp(const SmartReportApp());
}

class SmartReportApp extends StatelessWidget {
  const SmartReportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SmartReport',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087F8C)),
        scaffoldBackgroundColor: const Color(0xFFF5F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF164E59),
          elevation: 0,
          centerTitle: false,
        ),
      ),
      home: const SplashPage(),
    );
  }
}
