import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

final userName = ValueNotifier('Caleb Iheosonye');
final unit = ValueNotifier('kg');
final restSeconds = ValueNotifier(60);
final weeklyGoal = ValueNotifier(5);
final tabIndex = ValueNotifier(0);
final alerts = ValueNotifier<List<bool>>([true, true, false]);

String get initials => userName.value.trim().split(RegExp(r'\s+')).take(2).map((w) => w[0].toUpperCase()).join();

String weight(num kg) {
  final v = unit.value == 'kg' ? kg.toDouble() : kg * 2.20462;
  return '${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1)} ${unit.value}';
}

// name, target, sets, reps, sample weight in kg
const exercises = [
  ('Bench press', 'Chest · Barbell', 4, 8, 60.0),
  ('Shoulder press', 'Shoulders · Dumbbell', 3, 10, 20.0),
  ('Incline dumbbell', 'Upper chest', 3, 12, 22.5),
  ('Lateral raise', 'Side delts', 3, 15, 8.0),
  ('Triceps dips', 'Triceps · Bodyweight', 3, 12, 0.0),
];

Future<void> loadState() async {
  final p = await SharedPreferences.getInstance();
  themeMode.value = ThemeMode.values[p.getInt('theme') ?? 0];
  userName.value = p.getString('name') ?? userName.value;
  unit.value = p.getString('unit') ?? unit.value;
  restSeconds.value = p.getInt('rest') ?? restSeconds.value;
  weeklyGoal.value = p.getInt('goal') ?? weeklyGoal.value;
  alerts.value = p.getStringList('alerts')?.map((e) => e == '1').toList() ?? alerts.value;
  themeMode.addListener(() => p.setInt('theme', themeMode.value.index));
  userName.addListener(() => p.setString('name', userName.value));
  unit.addListener(() => p.setString('unit', unit.value));
  restSeconds.addListener(() => p.setInt('rest', restSeconds.value));
  weeklyGoal.addListener(() => p.setInt('goal', weeklyGoal.value));
  alerts.addListener(() => p.setStringList('alerts', [for (final a in alerts.value) a ? '1' : '0']));
}
