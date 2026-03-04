import 'package:flutter/material.dart';

/// Model representing a single onboarding page
class OnboardingPageModel {
  final String title;
  final String description;
  final IconData icon;
  final Color? iconColor;
  final Color? backgroundColor;

  const OnboardingPageModel({
    required this.title,
    required this.description,
    required this.icon,
    this.iconColor,
    this.backgroundColor,
  });

  OnboardingPageModel copyWith({
    String? title,
    String? description,
    IconData? icon,
    Color? iconColor,
    Color? backgroundColor,
  }) {
    return OnboardingPageModel(
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OnboardingPageModel &&
        other.title == title &&
        other.description == description &&
        other.icon == icon &&
        other.iconColor == iconColor &&
        other.backgroundColor == backgroundColor;
  }

  @override
  int get hashCode {
    return title.hashCode ^
        description.hashCode ^
        icon.hashCode ^
        iconColor.hashCode ^
        backgroundColor.hashCode;
  }
}
