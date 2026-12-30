import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';

class detailScreen extends StatefulWidget {
  const detailScreen({super.key});

  @override
  State<detailScreen> createState() => _detailScreenState();
}

class _detailScreenState extends State<detailScreen> {
  final List<Map<String, dynamic>> data = [
    {'Title': '45 min', 'Subtitle': 'Duration'},
    {'Title': '6', 'Subtitle': 'Exercises'},
    {'Title': 'Medium', 'Subtitle': 'Level'},
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>();
    final List<Map<String, dynamic>> Workoutdata = [
      {
        'name': 'Bench press',
        'target': 'Chest . Barbell',
        'tailing': Text('4 x 8'),
        'onTap': () {
          Navigator.pushNamed(context, '/activeScreen');
        },
      },
      {
        'name': 'Shoulder press',
        'target': 'Shoulders · Dumbbell',
        'tailing': Text(' 3 x 10'),
        'onTap': () {
      
        },
      },
      {
        'name': 'Incline dumbbell',
        'target': 'Upper chest',
        'tailing': Text(' 3 x 12'),
        'onTap': () {
      
        },
      },
      {
        'name': 'Lateral raise',
        'target': 'Side delts',
        'tailing': Text(' 3 x 15'),
        'onTap': () {
       
        },
      },
      {
        'name': 'Triceps dips',
        'target': 'Triceps · Bodyweight',
        'tailing': Text(' 3 x 12'),
        'onTap': () {
    
        },
      },
    ];
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.local_fire_department_outlined, size: 22),
            onPressed: () {},
          ),

          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: extraColors?.heroGradient(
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
                                    "Upper body push",
                                    style: textTheme.headlineLarge!.copyWith(
                                      color: colors.onPrimary,
                                    ),
                                  ),
                                  Text(
                                    "Chest, shoulders, triceps",
                                    style: textTheme.bodyMedium!.copyWith(
                                      color: colors.onPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                      'Exercises',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                   
                      'Last done 3 days ago',
                        style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Column(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < Workoutdata.length; i++)
                      card(
                        name: Workoutdata[i]['name'],
                        subtitle: Workoutdata[i]['target'],
                        tailing: Workoutdata[i]['tailing'],
                        leading: Text('${i+1}'), //check if this is working
                        onTap: Workoutdata[i]['onTap'] as VoidCallback,
                      ),
                  ],
                ),
                SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/homePage');
                  },
                  child: Text('Start workout'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
