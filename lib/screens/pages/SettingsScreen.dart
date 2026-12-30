import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final List<Map<String, dynamic>> notifications = [
    {'Title': 'Workout reminders', 'state': false},
    {'Title': 'Streak alerts', 'state': false},
    {'Title': 'Weekly summary', 'state': false},
  ];
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final List<Map<String, dynamic>> preferences = [
      {
        'Title': 'Appearance',
        'tailing': Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ValueListenableBuilder<ThemeMode>(
              valueListenable: themeMode,
              builder: (_, mode, __) => Text(switch (mode) {
                ThemeMode.system => 'System',
                ThemeMode.light => 'Light',
                ThemeMode.dark => 'Dark',
              }),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
        'onTap': () => showAppearanceSheet(context),
      },
      {
        'Title': 'Units',
        'tailing': const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Text('kg'), Icon(Icons.chevron_right)],
        ),
        'onTap': () {}, // TODO: units sheet
      },
      {
        'Title': 'Rest timer',
        'tailing': const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Text('60s'), Icon(Icons.chevron_right)],
        ),
        'onTap': () {}, // TODO: rest timer sheet
      },
    ];
    final List<Map<String, dynamic>> account = [
      {
        'Title': 'Change password',
        'tailing': const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.chevron_right)],
        ),
        'onTap': () {}, // TODO: Change password
      },
      {
        'Title': 'Delete account',
        'tailing': const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.chevron_right)],
        ),
        'onTap': () {}, // TODO: delect account
      },
    ];

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Settings', style: textTheme.headlineLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                       Text('Preferences', style: textTheme.bodySmall),
                SizedBox(height: 16),
             
                Material(
                  color: Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      width: 1.5,
                    ),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: preferences.length,
                    itemBuilder: (BuildContext context, int index) {
                      return settingcard(
                        title: '${preferences[index]['Title']}',
                        tailing: preferences[index]['tailing'] as Widget,
                        onTap: preferences[index]['onTap'] as VoidCallback,
                      );
                    },
                    separatorBuilder: (context, index) => const Divider(),
                  ),
                ),
                SizedBox(height: 16),
                   Text('Notifications', style: textTheme.bodySmall),
                    SizedBox(height: 16),
                Material(
                  color: Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      width: 1.5,
                    ),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: notifications.length,
                    itemBuilder: (BuildContext context, int index) {
                      return togglecard(
                        title: '${notifications[index]['Title']}',
                        value: notifications[index]['state'] as bool,
                        onChanged: (v) =>
                            setState(() => notifications[index]['state'] = v),
                      );
                    },

                    separatorBuilder: (context, index) => const Divider(),
                  ),
                ),
                SizedBox(height: 16),
                   Text('Account', style: textTheme.bodySmall),
                    SizedBox(height: 16),
                Material(
                  color: Colors.transparent,
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.outlineVariant,
                      width: 1.5,
                    ),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: account.length,
                    itemBuilder: (BuildContext context, int index) {
                      return settingcard(
                        title: '${account[index]['Title']}',
                        tailing: account[index]['tailing'] as Widget,
                        onTap: account[index]['onTap'] as VoidCallback,
                      );
                    },

                    separatorBuilder: (context, index) => const Divider(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> showAppearanceSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) => const AppearanceSheet(),
  );
}

class AppearanceSheet extends StatefulWidget {
  const AppearanceSheet({super.key});

  @override
  State<AppearanceSheet> createState() => _AppearanceSheetState();
}

class _AppearanceSheetState extends State<AppearanceSheet> {
  late ThemeMode _pending;
  // Describes the options only. No on/off state stored here.
  static const _options = [
    (title: 'System', mode: ThemeMode.system),
    (title: 'Light', mode: ThemeMode.light),
    (title: 'Dark', mode: ThemeMode.dark),
  ];
  @override
  void initState() {
    super.initState();
    _pending = themeMode.value;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Appearance',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Material(
              color: Colors.transparent,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  width: 1.5,
                ),
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _options.length,
                itemBuilder: (context, index) {
                  final option = _options[index];
                  return togglecard(
                    title: option.title,
                    value: _pending == option.mode,
                    onChanged: (_) => setState(() => _pending = option.mode),
                  );
                },
                separatorBuilder: (context, index) => const Divider(height: 1),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  themeMode.value = _pending;
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
