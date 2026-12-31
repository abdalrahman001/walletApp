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

  factory ExpenseCategory.fromJson(Map<String, dynamic> json) {
    return ExpenseCategory(
      id: json['id'] as String,
      name: json['name'] as String,
      colorValue: json['colorValue'] as int,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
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