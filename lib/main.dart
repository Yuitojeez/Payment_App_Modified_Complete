import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/product_page.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const PaymentApp(),
    ),
  );
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: const ProductPage(),
    );
  }
}

class AppTheme {
  // Brand colors: black, orange, white
  static const Color brandBlack = Color(0xFF0D0D0D);
  static const Color brandOrange = Color(0xFFFF6B00);
  static const Color brandWhite = Color(0xFFFFFFFF);
  static const Color surfaceGrey = Color(0xFFF5F5F5);
  static const Color borderGrey = Color(0xFFE8E8E8);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: brandOrange,
          onPrimary: brandWhite,
          secondary: brandBlack,
          onSecondary: brandWhite,
          error: Colors.red,
          onError: brandWhite,
          surface: brandWhite,
          onSurface: brandBlack,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F7F5),
          elevation: 0,
          foregroundColor: brandBlack,
        ),
        cardTheme: CardThemeData(
          color: brandWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderGrey, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: brandOrange,
            foregroundColor: brandWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            elevation: 0,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceGrey,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: brandOrange, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );
}
