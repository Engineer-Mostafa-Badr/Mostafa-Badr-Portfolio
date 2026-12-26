import 'package:flutter/material.dart';
import 'package:mostafa_badr_portfolio/core/services/page_params.dart';
import 'package:mostafa_badr_portfolio/utils/app_locale.dart';
import 'package:mostafa_badr_portfolio/utils/app_theme.dart';
import 'package:web/web.dart' as web;

/// Remembers the visitor's language and theme between visits.
///
/// A `?lang=` in the link wins over the remembered choice, because the person
/// who shared the link picked it on purpose.
class VisitorPrefs {
  const VisitorPrefs._();

  static const String _langKey = 'mb-lang';
  static const String _themeKey = 'mb-theme';

  /// Call once, before `runApp`.
  static void restore() {
    final lang = PageParams.read(PageParams.lang) ?? _read(_langKey);
    if (lang == 'ar') AppLocaleController.locale.value = AppLocaleController.ar;
    if (_read(_themeKey) == 'light') {
      AppThemeController.mode.value = ThemeMode.light;
    }
    _markDocument();

    AppLocaleController.locale.addListener(_onLocale);
    AppThemeController.mode.addListener(_onTheme);
  }

  static void _onLocale() {
    final code = AppLocaleController.locale.value.languageCode;
    _write(_langKey, code);
    PageParams.write(PageParams.lang, code == 'ar' ? 'ar' : null);
    _markDocument();
  }

  static void _onTheme() => _write(
        _themeKey,
        AppThemeController.mode.value == ThemeMode.light ? 'light' : 'dark',
      );

  /// Keeps `<html lang>` right for screen readers and browser translation.
  static void _markDocument() => web.document.documentElement?.setAttribute(
        'lang',
        AppLocaleController.locale.value.languageCode,
      );

  // Storage throws in some private windows. Losing the memory is fine there.
  static String? _read(String key) {
    try {
      return web.window.localStorage.getItem(key);
    } catch (_) {
      return null;
    }
  }

  static void _write(String key, String value) {
    try {
      web.window.localStorage.setItem(key, value);
    } catch (_) {
      return;
    }
  }
}
