import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';
import 'package:rally/component/appWidget.dart';

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen({super.key});

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  final List<String> listCategories = ['All', 'Strength', 'Cardio', 'Mobility'];
  int selectedIndex = 0;
  String query = '';
  final List<Map<String, dynamic>> data = [
    {
      'name': 'Upper body push',
      'time': '45 mins',
      'category': 'Strength',
      'tailing': Icon(Icons.chevron_right),
      'Leading': Icon(Icons.fitness_center),
       'route': '/detailScreen',
    },
    {
      'name': 'Leg day',
      'time': '50 mins',
      'category': 'Strength',
      'tailing': Icon(Icons.chevron_right),
      'Leading': Icon(Icons.fitness_center),
      'route':null,
    },
    {
      'name': 'Morning run',
      'time': '30 mins',
      'category': 'Cardio',
      'tailing': Icon(Icons.chevron_right),
      'Leading': Icon(Icons.fitness_center),
      'route': null,
    },
  ];
  List<Map<String, dynamic>> get filtered {
    final category = listCategories[selectedIndex];
    final q = query.trim().toLowerCase();
    return data.where((item) {
      final matchesCategory = category == 'All' || item['category'] == category;
      final matchesQuery =
          q.isEmpty || (item['name'] as String).toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final extraColors = Theme.of(context).extension<AppExtraColors>();
    final items = filtered;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Workouts', style: textTheme.headlineLarge),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  onChanged: (value) => setState(() => query = value),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search, size: 18),
                    hintText: 'Search workouts',
                  ),
                ),
                SizedBox(height: 16),
                FilterChips(
                  labels: listCategories,
                  selected: selectedIndex,
                  onSelected: (i) => setState(() => selectedIndex = i),
                ),
                SizedBox(height: 16),
                Column(
                  spacing: 12,
                  children: [
                    for (int i = 0; i < items.length; i++)
                      card(
                        name: '${items[i]['name']}',
                        subtitle: '${items[i]['time']}.${items[i]['category']}',
                        tailing: items[i]['tailing'],
                        leading: items[i]['Leading'],
                     onTap: () => Navigator.pushNamed(context, items[i]['route'] as String),
                      ),
                  ],
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
