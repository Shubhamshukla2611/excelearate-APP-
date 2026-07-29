import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/login_screen.dart';
import 'services/auth_service.dart';
import 'services/visitor_service.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const IfsoGatePassApp());
}

class IfsoGatePassApp extends StatelessWidget {
  const IfsoGatePassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => VisitorService()),
      ],
      child: MaterialApp(
        title: 'IFSO Gate Pass',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const LoginScreen(),
      ),
    );
  }
}
