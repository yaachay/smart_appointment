import 'package:flutter/material.dart';
import 'package:smart_appointment/app/app.dart';

class HomeMenu {
  HomeMenu({
    required this.icon,
    required this.label,
    this.color = AppColors.primary,
    this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onPressed;
}
