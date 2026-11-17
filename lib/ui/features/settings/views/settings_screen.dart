import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:weather_outfit_advisor/l10n/app_localizations.dart';
import 'package:weather_outfit_advisor/data/services/device_info_service.dart';
import 'package:weather_outfit_advisor/ui/features/settings/view_models/settings_view_model.dart';
import 'package:weather_outfit_advisor/ui/features/auth/auth_view_model.dart';
import 'package:weather_outfit_advisor/ui/core/widgets/ios_glass_card.dart';

/// Settings screen designed with iOS Inset Grouped style, fully adaptive to Light & Dark themes
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isGpsActive = true;
  String? _deviceModel;
  bool _loadingDeviceInfo = false;

  @override
  void initState() {
    super.initState();
    _loadDeviceInfo();
  }

  Future<void> _loadDeviceInfo() async {
    setState(() => _loadingDeviceInfo = true);
    final gps = await NativeWeatherToolsService.isGpsLocationEnabled();
    final model = await NativeWeatherToolsService.getDeviceModel();
    if (mounted) {
      setState(() {
        _isGpsActive = gps;
        _deviceModel = model;
        _loadingDeviceInfo = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();
    final authVm = context.watch<AuthViewModel>();
    final l10n = AppLocalizations.of(context);
    final platformName = kIsWeb
        ? 'Web'
        : switch (defaultTargetPlatform) {
            TargetPlatform.android => 'Android',
            TargetPlatform.iOS => 'iOS',
            TargetPlatform.macOS => 'macOS',
            TargetPlatform.windows => 'Windows',
            TargetPlatform.linux => 'Linux',
            TargetPlatform.fuchsia => 'Fuchsia',
          };

    final isDark = vm.themeMode == ThemeMode.dark ||
        (vm.themeMode == ThemeMode.system &&
            MediaQuery.of(context).platformBrightness == Brightness.dark);

    final scaffoldBg =
        isDark ? const Color(0xFF000000) : const Color(0xFFF2F2F7);
    final titleColor = isDark ? Colors.white : const Color(0xFF000000);
    final sectionTitleColor =
        isDark ? Colors.white.withValues(alpha: 0.5) : const Color(0xFF6C6C70);
    final rowTextColor = isDark ? Colors.white : const Color(0xFF000000);
    final rowSubtextColor =
        isDark ? Colors.white.withValues(alpha: 0.6) : const Color(0xFF8E8E93);
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.1)
        : const Color(0xFFC6C6C8).withValues(alpha: 0.4);

    return Scaffold(
      backgroundColor: scaffoldBg,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Text(
                  l10n?.settingsTitle ?? 'Настройки',
                  style: TextStyle(
                    color: titleColor,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ),

            // Section 0: Account & Profile
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _IosSectionHeader(
                        l10n?.profileAndSync ?? 'ПРОФИЛЬ И СИНХРОНИЗАЦИЯ',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFF007AFF),
                                      Color(0xFF5856D6)
                                    ],
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    authVm.displayName?.isNotEmpty == true
                                        ? authVm.displayName![0].toUpperCase()
                                        : (authVm.currentUser?.email
                                                    ?.isNotEmpty ==
                                                true
                                            ? authVm.currentUser!.email![0]
                                                .toUpperCase()
                                            : '?'),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      authVm.displayName?.isNotEmpty == true
                                          ? authVm.displayName!
                                          : (l10n?.userDefaultName ??
                                              'Пользователь'),
                                      style: TextStyle(
                                        color: rowTextColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      authVm.currentUser?.email ??
                                          (l10n?.guestMode ?? 'Гостевой режим'),
                                      style: TextStyle(
                                        color: rowSubtextColor,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.logout,
                                  color: Color(0xFFFF3B30),
                                  size: 22,
                                ),
                                tooltip: l10n?.logout ?? 'Выйти',
                                onPressed: () async {
                                  final confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (ctx) => AlertDialog(
                                      title: Text(l10n?.logoutTitle ??
                                          'Выход из аккаунта'),
                                      content: Text(l10n?.logoutConfirm ??
                                          'Вы уверены, что хотите выйти? Локальные данные сохранятся.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(ctx, false),
                                          child: Text(l10n?.cancel ?? 'Отмена'),
                                        ),
                                        ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFFFF3B30),
                                            foregroundColor: Colors.white,
                                          ),
                                          onPressed: () =>
                                              Navigator.pop(ctx, true),
                                          child: Text(l10n?.logout ?? 'Выйти'),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (confirm == true && context.mounted) {
                                    await authVm.logout();
                                    if (context.mounted) {
                                      context.go('/login');
                                    }
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                ),
              ),
            ),

            // Section 1: Appearance
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _IosSectionHeader(l10n?.themeTitle ?? 'ОФОРМЛЕНИЕ И ТЕМА',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.language,
                                      color: Color(0xFF34C759), size: 22),
                                  const SizedBox(width: 12),
                                  Text(
                                    l10n?.language ?? 'Язык интерфейса',
                                    style: TextStyle(
                                      color: rowTextColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              DropdownButton<String>(
                                value: vm.language,
                                dropdownColor: isDark
                                    ? const Color(0xFF1E1E24)
                                    : Colors.white,
                                underline: const SizedBox.shrink(),
                                icon: Icon(
                                  Icons.unfold_more,
                                  color: rowSubtextColor,
                                  size: 18,
                                ),
                                items: [
                                  DropdownMenuItem(
                                    value: 'ru',
                                    child: Text(l10n?.russian ?? 'Русский',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                  DropdownMenuItem(
                                    value: 'kk',
                                    child: Text(l10n?.kazakh ?? 'Қазақша',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                  DropdownMenuItem(
                                    value: 'en',
                                    child: Text(l10n?.english ?? 'English',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                ],
                                onChanged: (lang) {
                                  if (lang != null) vm.setLanguage(lang);
                                },
                              ),
                            ],
                          ),
                          Divider(color: dividerColor, height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.palette_outlined,
                                      color: Color(0xFF007AFF), size: 22),
                                  const SizedBox(width: 12),
                                  Text(
                                    l10n?.appTheme ?? 'Тема приложения',
                                    style: TextStyle(
                                      color: rowTextColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              DropdownButton<ThemeMode>(
                                value: vm.themeMode,
                                dropdownColor: isDark
                                    ? const Color(0xFF1E1E24)
                                    : Colors.white,
                                underline: const SizedBox.shrink(),
                                icon: Icon(
                                  Icons.unfold_more,
                                  color: rowSubtextColor,
                                  size: 18,
                                ),
                                items: [
                                  DropdownMenuItem(
                                    key: const ValueKey('theme_system'),
                                    value: ThemeMode.system,
                                    child: Text(l10n?.themeAuto ?? 'Авто',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                  DropdownMenuItem(
                                    key: const ValueKey('theme_light'),
                                    value: ThemeMode.light,
                                    child: Text(l10n?.themeLight ?? 'Светлая',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                  DropdownMenuItem(
                                    key: const ValueKey('theme_dark'),
                                    value: ThemeMode.dark,
                                    child: Text(l10n?.themeDark ?? 'Тёмная',
                                        style: TextStyle(color: rowTextColor)),
                                  ),
                                ],
                                onChanged: (mode) {
                                  if (mode != null) vm.setThemeMode(mode);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Section 2: Units
                    _IosSectionHeader(l10n?.unitsTitle ?? 'ЕДИНИЦЫ ИЗМЕРЕНИЯ',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.thermostat,
                                  color: Color(0xFFFF9500), size: 22),
                              const SizedBox(width: 12),
                              Text(
                                l10n?.temperatureUnit ?? 'Температура',
                                style: TextStyle(
                                  color: rowTextColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => vm.setTemperatureUnit(true),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: vm.isCelsius
                                        ? const Color(0xFF007AFF)
                                        : (isDark
                                            ? Colors.white
                                                .withValues(alpha: 0.1)
                                            : Colors.black
                                                .withValues(alpha: 0.06)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '°C',
                                    style: TextStyle(
                                      color: vm.isCelsius
                                          ? Colors.white
                                          : rowTextColor,
                                      fontWeight: vm.isCelsius
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () => vm.setTemperatureUnit(false),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: !vm.isCelsius
                                        ? const Color(0xFF007AFF)
                                        : (isDark
                                            ? Colors.white
                                                .withValues(alpha: 0.1)
                                            : Colors.black
                                                .withValues(alpha: 0.06)),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '°F',
                                    style: TextStyle(
                                      color: !vm.isCelsius
                                          ? Colors.white
                                          : rowTextColor,
                                      fontWeight: !vm.isCelsius
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Section 3: Notifications
                    _IosSectionHeader(l10n?.notificationsTitle ?? 'УВЕДОМЛЕНИЯ',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                      Icons.notifications_active_outlined,
                                      color: Color(0xFF34C759),
                                      size: 22),
                                  const SizedBox(width: 12),
                                  Text(
                                    l10n?.dailyAdvice ?? 'Ежедневный совет',
                                    style: TextStyle(
                                      color: rowTextColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              Switch.adaptive(
                                value: vm.notificationsEnabled,
                                activeTrackColor: const Color(0xFF34C759),
                                onChanged: vm.setNotificationsEnabled,
                              ),
                            ],
                          ),
                          if (vm.notificationsEnabled) ...[
                            Divider(color: dividerColor, height: 16),
                            Material(
                              color: Colors.transparent,
                              child: ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(Icons.schedule,
                                    color: rowSubtextColor, size: 20),
                                title: Text(
                                  l10n?.notificationTime ?? 'Время отправки',
                                  style: TextStyle(
                                      color: rowTextColor, fontSize: 15),
                                ),
                                trailing: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? Colors.white.withValues(alpha: 0.12)
                                        : const Color(0xFF007AFF)
                                            .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    '${vm.notificationTime.hour.toString().padLeft(2, '0')}:${vm.notificationTime.minute.toString().padLeft(2, '0')}',
                                    style: TextStyle(
                                      color: isDark
                                          ? const Color(0xFF64D2FF)
                                          : const Color(0xFF007AFF),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                onTap: () async {
                                  final time = await showTimePicker(
                                    context: context,
                                    initialTime: vm.notificationTime,
                                  );
                                  if (time != null) {
                                    await vm.setNotificationTime(time);
                                  }
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Section 4: About
                    _IosSectionHeader(l10n?.aboutTitle ?? 'О ПРИЛОЖЕНИИ',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildIosInfoRow(
                              l10n?.appLabel ?? 'Приложение',
                              'Weather & Outfit Advisor ($platformName)',
                              rowTextColor,
                              rowSubtextColor),
                          Divider(color: dividerColor, height: 16),
                          _buildIosInfoRow(l10n?.versionLabel ?? 'Версия',
                              '1.0.0 (Build 1)', rowTextColor, rowSubtextColor),
                          Divider(color: dividerColor, height: 16),
                          _buildIosInfoRow(
                              l10n?.weatherServerLabel ?? 'Метеосервер',
                              'OpenWeatherMap API 2.5',
                              rowTextColor,
                              rowSubtextColor),
                          Divider(color: dividerColor, height: 16),
                          _buildIosInfoRow(
                              l10n?.cartographyLabel ?? 'Картография',
                              'OpenStreetMap / flutter_map',
                              rowTextColor,
                              rowSubtextColor),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Section 5: Геолокационные сервисы (Platform Channel — Неделя 11)
                    _IosSectionHeader(
                        l10n?.systemServices ?? 'СИСТЕМНЫЕ СЕРВИСЫ',
                        color: sectionTitleColor),
                    IosGlassCard(
                      padding: const EdgeInsets.all(16),
                      child: _loadingDeviceInfo
                          ? const Center(
                              child: Padding(
                                padding: EdgeInsets.all(8),
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : Column(
                              children: [
                                _buildIosInfoRow(
                                  '🛰 ${l10n?.gpsStatus ?? 'Статус GPS модуля'}',
                                  _isGpsActive
                                      ? (l10n?.gpsActive ?? 'Активен')
                                      : (l10n?.gpsDisabled ?? 'Отключен'),
                                  rowTextColor,
                                  _isGpsActive ? Colors.green : Colors.orange,
                                ),
                                if (_deviceModel != null) ...[
                                  Divider(color: dividerColor, height: 16),
                                  _buildIosInfoRow(
                                      '📱 ${l10n?.deviceModel ?? 'Устройство'}',
                                      _deviceModel!,
                                      rowTextColor,
                                      rowSubtextColor),
                                ],
                                Divider(color: dividerColor, height: 16),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    TextButton.icon(
                                      icon:
                                          const Icon(Icons.vibration, size: 16),
                                      label: Text(l10n?.vibrationTest ??
                                          'Тест виброотклика'),
                                      style: TextButton.styleFrom(
                                        foregroundColor:
                                            const Color(0xFF007AFF),
                                        padding: EdgeInsets.zero,
                                      ),
                                      onPressed: () async {
                                        await NativeWeatherToolsService
                                            .vibrateWeatherAlert();
                                      },
                                    ),
                                    TextButton.icon(
                                      icon: const Icon(Icons.refresh, size: 16),
                                      label: Text(
                                          l10n?.checkButton ?? 'Проверить'),
                                      style: TextButton.styleFrom(
                                        foregroundColor:
                                            const Color(0xFF007AFF),
                                        padding: EdgeInsets.zero,
                                      ),
                                      onPressed: _loadDeviceInfo,
                                    ),
                                  ],
                                ),
                                Divider(color: dividerColor, height: 16),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    icon: const Icon(Icons.bug_report_outlined,
                                        size: 16, color: Colors.redAccent),
                                    label: Text(
                                      l10n?.crashlyticsTestButton ??
                                          'Тест отчёта Crashlytics',
                                      style: const TextStyle(
                                          color: Colors.redAccent,
                                          fontSize: 13),
                                    ),
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.zero,
                                    ),
                                    onPressed: () {
                                      FirebaseCrashlytics.instance.log(
                                          'User triggered manual test log');
                                      FirebaseCrashlytics.instance.recordError(
                                        Exception(
                                            'Тестовая ошибка для проверки Crashlytics'),
                                        StackTrace.current,
                                        reason:
                                            'Тестирование отчёта об ошибке (Неделя 14)',
                                      );
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(l10n
                                                  ?.crashlyticsTestSent ??
                                              'Отчёт об ошибке отправлен в Firebase Crashlytics'),
                                          duration: const Duration(seconds: 3),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IosSectionHeader extends StatelessWidget {
  const _IosSectionHeader(this.title, {required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
      child: Text(
        title,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}

Widget _buildIosInfoRow(
    String label, String value, Color textColor, Color subtextColor) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: TextStyle(color: textColor, fontSize: 15)),
      const SizedBox(width: 12),
      Flexible(
        child: Text(
          value,
          textAlign: TextAlign.end,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: subtextColor,
            fontSize: 14,
          ),
        ),
      ),
    ],
  );
}
