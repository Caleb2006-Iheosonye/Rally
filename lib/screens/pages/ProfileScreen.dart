import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<Map<String, dynamic>> data = [
    {'Title': '42', 'Subtitle': 'Workouts'},
    {'Title': '12', 'Subtitle': 'Best streak'},
    {'Title': '86 h', 'Subtitle': 'Trained'},
  ];
  final List<Map<String, dynamic>> settingData = [
    {'Title': 'Edit Profile', 'route': '/editProfile'},
    {'Title': 'Goals', 'route': '/goals'},
    {'Title': 'Settings', 'route': '/settingScreen'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>()!;
    final List<Map<String, dynamic>> badges = [
      {
        'Title': Icon(Icons.local_fire_department_outlined),
        'Subtitle': '7-day streak',
        'boxColor': Theme.of(context).extension<AppExtraColors>()!.accent,
        'iconColor': colors.onSecondary,
      },
      {
        'Title': Icon(Icons.fitness_center),
        'Subtitle': 'First 10',
        'boxColor': Theme.of(context).colorScheme.primary,
        'iconColor': Colors.white,
      },
      {
        'Title': Icon(Icons.check),
        'Subtitle': 'Goal hit',
        'boxColor': Theme.of(context).extension<AppExtraColors>()!.success,
        'iconColor': colors.onSecondary,
      },
    ];
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: extraColors.heroGradient(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.transparent,
                          child: Text(
                            'CI',
                            style: textTheme.titleLarge?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('Caleb Iheosonye', style: textTheme.titleLarge),
                    SizedBox(height: 12),
                    Text('Member since Nov 2026', style: textTheme.bodySmall),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < data.length; i++)
                      Expanded(
                        child: card(
                          centered: true,
                          name: '${data[i]['Title']}',
                          subtitle: '${data[i]['Subtitle']}',
                        ),
                      ),
                  ],
                ),

                SizedBox(height: 16),
                   Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Badges',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextButton(
                      onPressed: () {},//fix this 
                      child: const Text('3 of 12'),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < badges.length; i++)
                      Expanded(
                        child: card(
                          centered: true,
                          name: Container(
                            width: 40,
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: badges[i]['boxColor'] as Color,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconTheme(
                              data: IconTheme.of(context).copyWith(
                                color: badges[i]['iconColor'] as Color,
                              ),
                              child: badges[i]['Title'],
                            ),
                          ),
                          subtitle: '${badges[i]['Subtitle']}',
                        ),
                      ),
                  ],
                ),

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
                    itemCount: settingData.length,
                    itemBuilder: (BuildContext context, int index) {
                      return settingcard(
                        title: '${settingData[index]['Title']}',
                        tailing: const Icon(Icons.chevron_right),
                        onTap: () => Navigator.pushNamed(
                          context,
                          settingData[index]['route'] as String,
                        ),
                      );
                    },

                    separatorBuilder: (context, index) => const Divider(),
                  ),
                ),
                SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, 'settingScreen');
                  },
                  child: Text(
                    'Log out',
                    style: textTheme.bodyLarge?.copyWith(color: colors.error),
                  ),
                ),
                SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
