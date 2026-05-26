import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'screens/product_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Custom Earthy modern design palette tokens
    const Color primaryColor = Color(0xFF4E5E4E); // Sage Green
    const Color accentColor = Color(0xFFD38B6B);  // Terracotta
    const Color backgroundColor = Color(0xFFFAF7F2); // Warm Off-White Cream
    const Color textDark = Color(0xFF2A2D2A);

    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: MaterialApp(
        title: 'Solstice Goods Boutique',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: primaryColor,
            primary: primaryColor,
            secondary: accentColor,
            background: backgroundColor,
          ),
          scaffoldBackgroundColor: backgroundColor,
          
          // Custom Typography Themes
          textTheme: const TextTheme(
            titleLarge: TextStyle(
              color: textDark,
              fontFamily: 'Playfair Display',
              fontWeight: FontWeight.bold,
            ),
            bodyLarge: TextStyle(
              color: textDark,
              fontFamily: 'Inter',
            ),
            bodyMedium: TextStyle(
              color: textDark,
              fontFamily: 'Inter',
            ),
          ),

          // Custom Input Decoration Theme for search & coupon textfields
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: textDark.withOpacity(0.08), width: 1.0),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: textDark.withOpacity(0.08), width: 1.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: primaryColor, width: 1.5),
            ),
          ),

          // Chip theme configuration
          chipTheme: ChipThemeData(
            backgroundColor: Colors.white,
            selectedColor: primaryColor,
            labelStyle: const TextStyle(fontSize: 14.0, fontFamily: 'Inter'),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
            side: BorderSide(color: textDark.withOpacity(0.08)),
          ),
        ),
        home: const ProductListScreen(),
      ),
    );
  }
}
