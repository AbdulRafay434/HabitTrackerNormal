import 'package:flutter/material.dart';

class Habit {
  final String name;
  final IconData icon;
  final int currentStreak;
  bool isDoneToday;

  Habit({
    required this.name,
    required this.icon,
    required this.currentStreak,
    this.isDoneToday = false,
  });

  
}

