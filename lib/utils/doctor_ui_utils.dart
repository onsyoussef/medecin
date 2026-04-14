import 'package:flutter/material.dart';

import '../services/api_service.dart';

String doctorInitials(String name) {
  final parts =
      name.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
  if (parts.isEmpty) return '?';
  if (parts.length == 1) {
    return parts[0].substring(0, 1).toUpperCase();
  }
  return (parts[0].substring(0, 1) + parts[parts.length - 1].substring(0, 1))
      .toUpperCase();
}

List<String> conversationTags(dynamic raw) {
  if (raw is! List) return [];
  return raw.map((e) => e.toString()).toList();
}

bool isUrgentConversation(List<String> tags) => tags.contains('urgent');

bool isDemandeConversation(List<String> tags) => tags.contains('demande');

/// Aperçu sur 2 lignes (texte brut, tronqué).
String doctorFormBodyPreview(String raw, {int maxChars = 140}) {
  final lines = raw
      .replaceAll('\r\n', '\n')
      .split('\n')
      .map((l) => l.trim())
      .where((l) => l.isNotEmpty)
      .take(2)
      .join('\n');
  if (lines.length <= maxChars) return lines;
  return '${lines.substring(0, maxChars).trim()}…';
}

/// Avatar patient côté médecin : photo réseau si disponible, sinon initiales.
Widget patientAvatarForDoctor({
  required String name,
  String? patientPhotoPath,
  double radius = 22,
  Color backgroundColor = const Color(0xFFE8F6FC),
  Color accentColor = const Color(0xFF4FA8D5),
}) {
  final url = ApiService.resolveMediaUrl(patientPhotoPath);
  final hasUrl = url.isNotEmpty;
  return CircleAvatar(
    radius: radius,
    backgroundColor: backgroundColor,
    backgroundImage: hasUrl ? NetworkImage(url) : null,
    onBackgroundImageError: hasUrl ? (_, _) {} : null,
    child: hasUrl
        ? null
        : Text(
            doctorInitials(name),
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.w600,
              fontSize: radius * 0.9,
            ),
          ),
  );
}
