import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'screens/customer/homepage_screen.dart';
import 'screens/admin/product_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CurveFit - BigSize Fashion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF914B34), // Terracotta
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF914B34),
          primary: const Color(0xFF914B34),
          secondary: const Color(0xFF5D5F5B),
          tertiary: const Color(0xFF2A6767),
          surface: const Color(0xFFFCF9F8),
        ),
        scaffoldBackgroundColor: const Color(0xFFFCF9F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFCF9F8),
          elevation: 0,
          iconTheme: IconThemeData(color: Color(0xFF54433E)),
          centerTitle: true,
        ),
      ),
      home: const RoleRouter(),
    );
  }
}

class RoleRouter extends StatelessWidget {
  const RoleRouter({super.key});

  @override
  Widget build(BuildContext context) {
    // Read the current active role from AppState
    final appState = Provider.of<AppState>(context);

    if (appState.currentRole == 'admin') {
      return const AdminProductListScreen();
    } else {
      return const CustomerHomepageScreen();
    }
  }
}
