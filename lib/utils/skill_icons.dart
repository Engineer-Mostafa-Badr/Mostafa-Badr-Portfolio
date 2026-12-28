import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Material icons, except for the two brand marks. The release build drops
/// Font Awesome glyphs it only sees inside a const object like this one, which
/// leaves empty boxes on the live site. Flutter and GitHub survive because the
/// footer uses them too.
class SkillIcon {
  final IconData? icon;
  final FaIconData? brand;
  final Color color;

  const SkillIcon(IconData this.icon, this.color) : brand = null;
  const SkillIcon.brand(FaIconData this.brand, this.color) : icon = null;
}

SkillIcon iconForSkill(String skill, Color fallback) {
  final key = skill.toLowerCase();

  if (key.contains('flutter') && !key.contains('flutter_map')) {
    return const SkillIcon.brand(FontAwesomeIcons.flutter, Color(0xFF42A5F5));
  }
  if (key.contains('dart')) {
    return const SkillIcon(Icons.code_rounded, Color(0xFF0175C2));
  }
  if (key.contains('firebase')) {
    return const SkillIcon(Icons.local_fire_department_outlined, Color(0xFFFFA000));
  }
  if (key.contains('supabase')) {
    return const SkillIcon(Icons.storage_outlined, Color(0xFF3ECF8E));
  }
  if (key.contains('odoo')) {
    return const SkillIcon(Icons.inventory_2_outlined, Color(0xFF714B67));
  }
  if (key.contains('laravel')) {
    return const SkillIcon(Icons.php_rounded, Color(0xFFFF2D20));
  }
  if (key.contains('node')) {
    return const SkillIcon(Icons.javascript_rounded, Color(0xFF68A063));
  }
  if (key.contains('rest')) {
    return const SkillIcon(Icons.cloud_download_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('json-rpc') || key.contains('jsonrpc')) {
    return const SkillIcon(Icons.data_object_rounded, Color(0xFF9C7BFF));
  }
  if (key.contains('dio')) {
    return const SkillIcon(Icons.lan_outlined, Color(0xFF22D3EE));
  }
  if (key.contains('bearer') || key.contains('cookie auth')) {
    return const SkillIcon(Icons.key_rounded, Color(0xFFFFD700));
  }
  if (key.contains('swagger')) {
    return const SkillIcon(Icons.integration_instructions_outlined, Color(0xFF85EA2D));
  }
  if (key.contains('postman')) {
    return const SkillIcon(Icons.send_outlined, Color(0xFFFF6C37));
  }
  if (key.contains('bloc') || key.contains('cubit')) {
    return const SkillIcon(Icons.widgets_outlined, Color(0xFF02569B));
  }
  if (key.contains('provider')) {
    return const SkillIcon(Icons.share_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('getx')) {
    return const SkillIcon(Icons.bolt_rounded, Color(0xFF8E44AD));
  }
  if (key.contains('oop')) {
    return const SkillIcon(Icons.account_tree_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('solid')) {
    return const SkillIcon(Icons.view_in_ar_outlined, Color(0xFFFF8A65));
  }
  if (key.contains('clean architecture')) {
    return const SkillIcon(Icons.schema_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('design pattern')) {
    return const SkillIcon(Icons.category_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('clean code')) {
    return const SkillIcon(Icons.cleaning_services_outlined, Color(0xFF69F0AE));
  }
  if (key.contains('mvvm')) {
    return const SkillIcon(Icons.layers_outlined, Color(0xFFFFD700));
  }
  if (key.contains('responsive')) {
    return const SkillIcon(Icons.devices_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('cross-platform')) {
    return const SkillIcon(Icons.layers_outlined, Color(0xFFFFD700));
  }
  if (key.contains('push notification')) {
    return const SkillIcon(Icons.notifications_outlined, Color(0xFFFFD700));
  }
  if (key.contains('payment')) {
    return const SkillIcon(Icons.credit_card_outlined, Color(0xFF69F0AE));
  }
  if (key.contains('google map')) {
    return const SkillIcon(Icons.location_on_outlined, Color(0xFF34A853));
  }
  if (key.contains('openstreetmap') || key.contains('flutter_map')) {
    return const SkillIcon(Icons.map_outlined, Color(0xFF7EBC6F));
  }
  if (key.contains('geolocation') || key.contains('gps')) {
    return const SkillIcon(Icons.my_location_outlined, Color(0xFF22D3EE));
  }
  if (key.contains('otp')) {
    return const SkillIcon(Icons.verified_user_outlined, Color(0xFFFFD700));
  }
  if (key.contains('voice') || key.contains('whisper')) {
    return const SkillIcon(Icons.mic_none_outlined, Color(0xFFFF6B6B));
  }
  if (key.contains('share intent') || key == 'share') {
    return const SkillIcon(Icons.share_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('file picker') || key.contains('document')) {
    return const SkillIcon(Icons.description_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('qr') || key.contains('nfc')) {
    return const SkillIcon(Icons.qr_code_scanner_outlined, Color(0xFF69F0AE));
  }
  if (key.contains('hijri') || key.contains('calendar')) {
    return const SkillIcon(Icons.calendar_month_outlined, Color(0xFFFBBF24));
  }
  if (key.contains('offline') || key.contains('queue')) {
    return const SkillIcon(Icons.cloud_sync_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('multi-tenant') || key.contains('multi tenant')) {
    return const SkillIcon(Icons.apartment_outlined, Color(0xFF22D3EE));
  }
  if (key.contains('rtl')) {
    return const SkillIcon(Icons.translate_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('localization')) {
    return const SkillIcon(Icons.translate_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('secure storage') || key.contains('keychain') || key.contains('keystore')) {
    return const SkillIcon(Icons.lock_outlined, Color(0xFFFFD700));
  }
  if (key.contains('shared preferences')) {
    return const SkillIcon(Icons.save_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('performance')) {
    return const SkillIcon(Icons.speed_outlined, Color(0xFFFF8A65));
  }
  if (key == 'git') {
    return const SkillIcon(Icons.commit_outlined, Color(0xFFF05032));
  }
  if (key.contains('automated test')) {
    return const SkillIcon(Icons.checklist_rounded, Color(0xFF69F0AE));
  }
  if (key.contains('augmented')) {
    return const SkillIcon(Icons.view_in_ar_outlined, Color(0xFF5EEAD4));
  }
  if (key.contains('ci/cd')) {
    return const SkillIcon(Icons.autorenew_outlined, Color(0xFF40C4FF));
  }
  if (key.contains('github')) {
    return const SkillIcon.brand(FontAwesomeIcons.github, Color(0xFFFFFFFF));
  }
  if (key.contains('sentry')) {
    return const SkillIcon(Icons.bug_report_outlined, Color(0xFF8C5898));
  }
  if (key.contains('icon') || key.contains('splash')) {
    return const SkillIcon(Icons.app_shortcut_outlined, Color(0xFFFFD700));
  }
  if (key.contains('obfuscation') || key.contains('proguard') || key.contains('r8')) {
    return const SkillIcon(Icons.visibility_off_outlined, Color(0xFFFF8A65));
  }
  if (key.contains('play console') || key.contains('app store connect')) {
    return const SkillIcon(Icons.shop_outlined, Color(0xFF34A853));
  }
  if (key.contains('figma')) {
    return const SkillIcon(Icons.draw_outlined, Color(0xFFF24E1E));
  }
  if (key.contains('feature-first') || key.contains('feature first')) {
    return const SkillIcon(Icons.account_tree_outlined, Color(0xFF22D3EE));
  }
  if (key.contains('repository pattern')) {
    return const SkillIcon(Icons.storage_outlined, Color(0xFF9C7BFF));
  }
  if (key.contains('go_router') || key.contains('routing')) {
    return const SkillIcon(Icons.alt_route_outlined, Color(0xFF22D3EE));
  }
  if (key.contains('get_it') || key.contains('service locator') || key.contains('dependency injection')) {
    return const SkillIcon(Icons.hub_outlined, Color(0xFFFFD700));
  }

  return SkillIcon(Icons.code_rounded, fallback);
}
