import 'package:flutter/material.dart';

extension StringExtensions on String {
  bool get isBlank => trim().isEmpty;
  bool get isNotBlank => trim().isNotEmpty;
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  String get toTitleCase => split(' ').map((w) => w.capitalize).join(' ');
  bool get isValidTopic => isNotBlank && length >= 3 && length <= 50;

  // Puzzle-specific
  String get toGridLetter => trim().toUpperCase().characters.first;
  bool get isSingleLetter => trim().length == 1;
}

extension NullableStringExtensions on String? {
  bool get isNullOrBlank => this == null || this!.trim().isEmpty;
  String get orEmpty => this ?? '';
}