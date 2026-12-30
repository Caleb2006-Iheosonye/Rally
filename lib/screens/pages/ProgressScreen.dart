import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';
import 'package:fl_chart/fl_chart.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  final List<String> listCategories = ['Week', 'Month', 'Year'];
  int selectedIndex = 0;
  final List<Map<String, dynamic>> progressData = [
    {'Title': '4', 'Subtitle': 'Workouts'},

    {'Title': '3h 12m', 'Subtitle': 'Time'},
    {'Title': '12,480', 'Subtitle': 'kg lifted'},
  ];
  final List<Map<String, dynamic>> data = [
    {
      'name': 'Bench press',
      'progress': '+2.5 kg this week',
      'tailing': Text('62.5 kg'),
      'onTap': () {
       
        },
    },
    {
      'name': 'Squat',
      'progress': '+5 kg this week',
      'tailing': Text('100 kg'),
       'onTap': () {
       
        },
    },
  ];
  
  final List<int> levels = const [
    0, 2, 4, 1, 0, 3, 0, // Week 1
    1, 1, 3, 4, 2, 0, 0, // Week 2
    0, 0, 2, 2, 3, 4, 1, // Week 3
    3, 4, 1, 0, 1, 2, 2, // Week 4
  ];
  final List<double> volume = [40, 65, 30, 80, 55, 20, 10];
  final List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  Color _cellColor(BuildContext context, int level) {
    final colors = Theme.of(context).colorScheme;
    if (level == 0) return context.extra.surfaceAlt;
    return colors.primary.withValues(alpha: level / 4);
  }

  Color _barColor(BuildContext context, double value) {
    final level = (value / 20).ceil().clamp(1, 5); // 1 to 4
    return Theme.of(context).colorScheme.primary.withValues(alpha: level / 4);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Progress', style: textTheme.headlineLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 12,
                children: [
                  FilterChips(
                    labels: listCategories,
                    selected: selectedIndex,
                    onSelected: (i) => setState(() => selectedIndex = i),
                  ),
                  Row(
                    spacing: 12,
                    children: [
                      for (final item in progressData)
                        Expanded(
                          child: card(
                            centered: true,
                            name: '${item['Title']}',
                            subtitle: '${item['Subtitle']}',
                          ),
                        ),
                    ],
                  ),
        
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: SizedBox(
                        height: 160,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Header Text
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Workouts per day',
                                  style: textTheme.bodyLarge,
                                ),
                                Text(
                                  '+25% vs last week',
                                  style: textTheme.bodySmall!.copyWith(
                                    color: context.extra.success,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // 2. BarChart wrapped in Expanded
                            Expanded(
                              child: BarChart(
                                BarChartData(
                                  maxY: 100,
                                  gridData: const FlGridData(show: false),
                                  borderData: FlBorderData(show: false),
                                  titlesData: FlTitlesData(
                                    topTitles: const AxisTitles(),
                                    leftTitles: const AxisTitles(),
                                    rightTitles: const AxisTitles(),
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        reservedSize: 24,
                                        getTitlesWidget: (value, meta) =>
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                top: 6,
                                              ),
                                              child: Text(
                                                days[value.toInt()],
                                                style: textTheme.bodySmall,
                                              ),
                                            ),
                                      ),
                                    ),
                                  ),
                                  barGroups: [
                                    for (int i = 0; i < volume.length; i++)
                                      BarChartGroupData(
                                        x: i,
                                        barRods: [
                                          BarChartRodData(
                                            toY: volume[i],
                                            width: 20,
                                            color: _barColor(
                                              context,
                                              volume[i],
                                            ),
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(
                                                    AppRadius.xs,
                                                  ),
                                                ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Align(
                        child: SizedBox(
                          width: 220,
                          child: Column(
                            mainAxisSize: MainAxisSize
                                .min, // Wraps tightly around content
                            crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left edge of the grid
                            children: [
                              // 1. Your Header Text
                              Text(
                                'Last 4 weeks',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(
                                height: 12,
                              ), // Spacing between text and grid

                              GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 7,
                                mainAxisSpacing: 4,
                                crossAxisSpacing: 4,
                                children: [
                                  for (final level in levels)
                                    Container(
                                      decoration: BoxDecoration(
                                        color: _cellColor(context, level),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                
                    Text('Personal records',style: Theme.of(context).textTheme.titleLarge,),
                  
                Column(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < data.length; i++)
                      card(
                        name: data[i]['name'],
                        subtitle: data[i]['progress'],
                        tailing: data[i]['tailing'],
                        leading: Text('${i+1}'), //check if this is working
                        onTap: data[i]['onTap'] as VoidCallback,
                      ),
                  ],
                ),
                SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
