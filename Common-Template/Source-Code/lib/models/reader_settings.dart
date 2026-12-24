import 'package:material_ui/material_ui.dart';

class ReaderSettings {
  const ReaderSettings({
    this.themeMode = ThemeMode.system,
    this.fontSize = 17.0,
    this.lineHeight = 1.65,
    this.smartSuggestions = true,
    this.autoBookmarkKeyPages = true,
  });

  final ThemeMode themeMode;
  final double fontSize;
  final double lineHeight;
  final bool smartSuggestions;
  final bool autoBookmarkKeyPages;

  ReaderSettings copyWith({
    ThemeMode? themeMode,
    double? fontSize,
    double? lineHeight,
    bool? smartSuggestions,
    bool? autoBookmarkKeyPages,
  }) {
    return ReaderSettings(
      themeMode: themeMode ?? this.themeMode,
      fontSize: fontSize ?? this.fontSize,
      lineHeight: lineHeight ?? this.lineHeight,
      smartSuggestions: smartSuggestions ?? this.smartSuggestions,
      autoBookmarkKeyPages:
          autoBookmarkKeyPages ?? this.autoBookmarkKeyPages,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'themeMode': themeMode.name,
      'fontSize': fontSize,
      'lineHeight': lineHeight,
      'smartSuggestions': smartSuggestions,
      'autoBookmarkKeyPages': autoBookmarkKeyPages,
    };
  }

  factory ReaderSettings.fromJson(Map<String, dynamic> json) {
    final modeName = json['themeMode']?.toString() ?? 'system';
    final themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.name == modeName,
      orElse: () => ThemeMode.system,
    );
    return ReaderSettings(
      themeMode: themeMode,
      fontSize: (json['fontSize'] as num?)?.toDouble().clamp(14.0, 24.0) ?? 17.0,
      lineHeight:
          (json['lineHeight'] as num?)?.toDouble().clamp(1.35, 2.0) ?? 1.65,
      smartSuggestions: json['smartSuggestions'] as bool? ?? true,
      autoBookmarkKeyPages: json['autoBookmarkKeyPages'] as bool? ?? true,
    );
  }
}
