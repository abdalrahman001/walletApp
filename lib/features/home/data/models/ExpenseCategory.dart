import 'package:flutter/material.dart';

class ExpenseCategory {
  final String id;
  final String name;
  final int colorValue;
  final String icon;

  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.icon,
  });

  Color get color => Color(colorValue);

  IconData get iconData => icon.toIcon();

  factory ExpenseCategory.fromMap(Map<String, dynamic> map) {
    return ExpenseCategory(
      id: map['id'] as String,
      name: map['name'] as String,
      colorValue: map['colorValue'] as int,
      icon: map['icon'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'colorValue': colorValue,
      'icon': icon,
    };
  }

  ExpenseCategory copyWith({
    String? id,
    String? name,
    int? colorValue,
    String? icon,
  }) {
    return ExpenseCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      colorValue: colorValue ?? this.colorValue,
      icon: icon ?? this.icon,
    );
  }
}

extension IconStringExtension on String {

  IconData toIcon() {

    switch (this) {

      case 'restaurant':
        return Icons.restaurant;

      case 'directions_car':
        return Icons.directions_car;

      case 'receipt_long':
        return Icons.receipt_long;

      case 'shopping_bag':
        return Icons.shopping_bag;

      case 'medical_services':
        return Icons.medical_services;

      case 'more_horiz':
        return Icons.more_horiz;

      default:
        return Icons.category;
    }
  }
}