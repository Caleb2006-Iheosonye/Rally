import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';
import 'package:rally/component/app_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

enum DayState { done, today, upcoming }

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> data = [
    {
      'name': 'Leg day',
      'day': 'Wednesday',
      'category': 'Quads, glutes',
      'tailing': Text(' 50 min'),
      'Leading': Text('W'),
    },
    {
      'name': 'Morning run',
      'day': 'Thursday',
      'category': ' Cardio',
      'tailing': Text(' 30 min'),
      'Leading': Text('T'),
    },
  ];
  final List<Map<String, dynamic>> calData = [
    {'Title': '420', 'Subtitle': 'kcal burned'},
    {'Title': '135', 'Subtitle': 'minutes'},
    {'Title': '12', 'Subtitle': 'sets'},
  ];

  static const _days = [
    ('M', DayState.done),
    ('T', DayState.done),
    ('W', DayState.done),
    ('T', DayState.done),
    ('F', DayState.today),
    ('S', DayState.upcoming),
    ('S', DayState.upcoming),
  ];

  Widget _day(BuildContext context, String letter, DayState state) {
    final colors = Theme.of(context).colorScheme;

    final fill = switch (state) {
      DayState.done => context.extra.accent,
      DayState.today => Colors.transparent,
      DayState.upcoming => context.extra.surfaceAlt,
    };

    return Column(
      children: [
        Text(letter, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 4),
        Container(
          width: 24,
          height: 36,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: state == DayState.today
                ? Border.all(color: colors.primary)
                : null,
          ),
          child: state == DayState.done
              ? Icon(Icons.check, size: 16, color: colors.onSecondary)
              : null,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>()!;
    final now = DateTime.now();
    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: extraColors.heroGradient(
                          Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      child: CircleAvatar(
                        backgroundColor: Colors.transparent,
                        child: Text(
                          initials,
                          style: textTheme.bodyLarge!.copyWith(
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weekdays[now.weekday - 1]}, ${now.day} ${months[now.month - 1]}',
                            style: textTheme.bodySmall,
                          ),
                          Text(
                            'Hi, ${userName.value.split(' ').first}',
                            style: textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: context.extra.accent,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Text(
                        '5 day streak',
                        style: textTheme.bodySmall!.copyWith(
                          color: colors.onSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: extraColors.heroGradient(
                      Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  child: Stack(
                    children: [
                      // 1. Background flame icon positioned at the top right
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Icon(
                          Icons.local_fire_department_outlined,
                          size: 120,
                          color: Colors.white.withValues(
                            alpha: 0.15,
                          ), // Subtle watermark look
                          //change the color later
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Today.Push day",
                              style:textTheme.bodySmall!.copyWith(color: colors.onPrimary)
                            ),
                            Text(
                              "Upper body push",
                              style: textTheme.titleLarge!.copyWith(color: colors.onPrimary)
                            ),
                            Text(
                              "45 min.6 exercises.5200 kg",
                              style: textTheme.bodyMedium!.copyWith(color: colors.onPrimary)

                            ),
                            SizedBox(height: 12),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                backgroundColor: colors.surface,
                                foregroundColor: colors.onSurface,
                              ),
                              onPressed: () {},
                              child: Text('Start workout'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  for (final (letter, state) in _days)
                                    _day(context, letter, state),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '4 of 5 workouts done this week',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < calData.length; i++)
                      Expanded(
                        child: card(
                          centered: true,
                          name: '${calData[i]['Title']}',
                          subtitle: '${calData[i]['Subtitle']}',
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Up next',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    TextButton(
                      onPressed: () =>   Navigator.pushNamed(context, '/workoutsPage'),//fix this 
                      child: const Text('See all'),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Column(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < data.length; i++)
                      card(
                        name: '${data[i]['name']}',
                        subtitle: '${data[i]['day']}.${data[i]['category']}',
                        tailing: data[i]['tailing'],
                        leading: data[i]['Leading'],
                        onTap: () {},
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
