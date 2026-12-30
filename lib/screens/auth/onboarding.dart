import 'dart:math';

import 'package:rally/component/touchable_opacity.dart';
import 'package:material_ui/material_ui.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:rally/theme/app_theme.dart';

class onboarding extends StatelessWidget {
  const onboarding({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>();
    return Scaffold(
      body: SafeArea(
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
                        centerSpaceRadius: 51,
                        sectionsSpace: 2,
                        sections: [
                           PieChartSectionData(
                            color: extraColors!.accent,
                            value: 75,
                            radius: 25,
                            showTitle: false,
                           ),
                            PieChartSectionData(
                            color: extraColors.surfaceAlt,
                            value: 25,
                            radius: 25,
                            showTitle: false,
                           )
                           ]
                      ),
                    ),
                    IgnorePointer(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                         Text('5',style: textTheme.displayLarge,
                textAlign: TextAlign.center,)
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Build a streak that sticks',
                style: textTheme.headlineLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'Plan workouts, log sets and see progress each week.',
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
                   Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 6,
                children: [
                  for (var i = 0; i < 3; i++)
                    Container(
                      width: i == 0 ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == 0 ? colors.primary : extraColors.surfaceAlt,
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/signup');
                },
                child: Text('Get Started'),
              ),
              SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/login');
                },
                child: Text('I have an account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
