import 'package:material_ui/material_ui.dart';

class BankColors {
  static const navy = Color(0xFF102C3A);
  static const green = Color(0xFF2CB67D);
  static const canvas = Color(0xFFF5F7F8);
  static const muted = Color(0xFF7C8B91);
}

final bankTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: BankColors.canvas,
  colorScheme: ColorScheme.fromSeed(
    seedColor: BankColors.green,
    primary: BankColors.navy,
    secondary: BankColors.green,
    surface: Colors.white,
  ),
  fontFamily: 'Roboto',
);
