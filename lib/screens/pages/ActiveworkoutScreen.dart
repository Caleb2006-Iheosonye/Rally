import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';
import 'package:fl_chart/fl_chart.dart';

class ActiveworkoutScreen extends StatefulWidget {
  const ActiveworkoutScreen({super.key});

  @override
  State<ActiveworkoutScreen> createState() => _ActiveworkoutScreenState();
}

class _ActiveworkoutScreenState extends State<ActiveworkoutScreen> {
  // Header is no longer part of the data
  final List<Map<String, String>> sets = [
    {'set': '1', 'weight': '60 kg', 'reps': '8'},
    {'set': '2', 'weight': '60 kg', 'reps': '8'},
    {'set': '3', 'weight': '62.5 kg', 'reps': '8'},
    {'set': '4', 'weight': '65 kg', 'reps': '8'},
  ];

  Widget _tableRow(
    String set,
    String weight,
    String reps, {
    TextStyle? style,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(child: Text(set, style: style)),
          Expanded(child: Text(weight, style: style)),
          Expanded(child: Text(reps, style: style)),
          SizedBox(width: 32, child: trailing),
        ],
      ),
    );
  }
  
String _clock(int s) => '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>();
 
    return Scaffold(
         appBar: AppBar(
        centerTitle: true,
        leading: IconBox(Icons.chevron_left, onTap: () => Navigator.pop(context)),
        title: Column(
          children: [
            Text('Bench press', style: textTheme.bodyLarge),
            Text('Exercise 1 of 6', style: textTheme.bodySmall),
          ],
        ),
        actions: [Padding(padding: const EdgeInsets.only(right: 16), child: Text(_clock(728), style: textTheme.bodySmall))],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 160,
                  width: 160,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      PieChart(
                        PieChartData(
                          startDegreeOffset: -90,
                          centerSpaceRadius: 60,
                          sectionsSpace: 2,
                          sections: [
                            PieChartSectionData(
                              color: extraColors!.accent,
                              value: 45,
                              radius: 15,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              color: extraColors.surfaceAlt,
                              value: 55,
                              radius: 15,
                              showTitle: false,
                            ),
                          ],
                        ),
                      ),
                      IgnorePointer(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '0:45',
                              style: textTheme.displayLarge,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                   Text(
                   
                      'Rest · Next: set 3',
                        style: Theme.of(context).textTheme.bodySmall,
                    ),
                SizedBox(height: 16),
                Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      _tableRow(
                        'Set',
                        'Weight',
                        'Reps',
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      for (final item in sets) ...[
                        Divider(height: 1, color: colors.outlineVariant),
                        _tableRow(
                          item['set']!,
                          item['weight']!,
                          item['reps']!,
                          style: textTheme.bodyLarge,
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  clipBehavior:
                      Clip.antiAlias, // Clips child to the rounded decoration
                  decoration: BoxDecoration(
                    color: colors.surfaceContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [Text('Up next'), Text('Shoulder press')],
                      ),
                      Text('3 × 10'),
                    ],
                  ),
                ),

                SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '');
                  },
                  child: Text('Complete set'),
                ),
                SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '');
                  },
                  child: Text('Skip rest'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
 