import 'package:material_ui/material_ui.dart';

import 'pages/dashboard_page.dart';

class ClassworkApp extends StatelessWidget {
  const ClassworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork 3',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B7F5C)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7F6),
      ),
      home: const DashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
