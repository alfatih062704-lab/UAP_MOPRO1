import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'views/auth/auth_wrapper.dart';
import 'views/checkout/checkout_page.dart';

void main() {
  runApp(const DapoerinApp());
}

class DapoerinApp extends StatelessWidget {
  const DapoerinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,

      // AUTO CEK LOGIN
      home: const AuthWrapper(),

      routes: {
        '/checkout': (context) => const CheckoutPage(),
      },
    );
  }
}
