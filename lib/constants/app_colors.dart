import 'package:flutter/material.dart';

class AppColors {
  // Primary Color (White as primary)
  static const Color primary = Colors.white;
  static const Color onPrimary = Color(0xFF1B1B1B); // Text on white
  
  // Secondary Color (Light green as secondary)
  static const Color secondary = Color(0xFF4CAF50); // Your light green
  static const Color onSecondary = Colors.white; // Text on green
  
  // Surface colors
  static const Color surface = Colors.white;
  static const Color onSurface = Color(0xFF1B1B1B);
  static const Color surfaceVariant = Color(0xFFF5F5F5); // Lighter background
  
  // Background colors
  static const Color background = Color(0xFFF0F0F0);
  static const Color onBackground = Color(0xFF1B1B1B);
  
  // WeChat specific colors
  static const Color wechatGreen = Color(0xFF07C160); // WeChat's iconic green
  static const Color wechatChatBg = Color(0xFFEBEBEB); // Chat background gray
  static const Color wechatUnread = Color(0xFF07C160); // Unread badge green
  static const Color wechatTabSelected = Color(0xFF07C160); // Selected tab green
  static const Color wechatTabUnselected = Color(0xFF999999); // Unselected tab
  
  // Status colors
  static const Color online = Color(0xFF07C160);
  static const Color offline = Color(0xFF999999);
  static const Color away = Color(0xFFFFB300);
  
  // Chat bubble colors
  static const Color chatBubbleSent = Color(0xFF95EC69); // Light green for sent
  static const Color chatBubbleReceived = Colors.white; // White for received
  
  // Border/Outline colors
  static const Color outline = Color(0xFFE0E0E0);
  static const Color outlineVariant = Color(0xFFC8E6C9);
  
  // Text colors
  static const Color textPrimary = Color(0xFF1B1B1B);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color textDisabled = Color(0xFFCCCCCC);
  
  // State colors
  static const Color focus = Color(0xFF4CAF50);
  static const Color hover = Color(0x144CAF50);
  static const Color pressed = Color(0x334CAF50);
  
  // Other semantic colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);
  static const Color error = Color(0xFFFA5151);
  
  // Gradients
  static const Color gradientStart = Color(0xFF2AFADF);
  static const Color gradientEnd = Color(0xFF4C83FF);
  
  // Convenience getters
  static const Color kWhite = primary;
  static const Color kLightGreen = secondary;
  static const Color kLightGreenBg = surfaceVariant;
  static const Color kTextDark = textPrimary;
}