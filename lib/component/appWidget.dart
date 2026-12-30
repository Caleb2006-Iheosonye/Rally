import 'package:material_ui/material_ui.dart';
import 'package:rally/theme/app_theme.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({
    super.key,
    required this.labels,
    required this.selected,
    required this.onSelected,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int i = 0; i < labels.length; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              ChoiceChip(
                label: Text(labels[i]),
                selected: i == selected,
                onSelected: (_) => onSelected(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class card extends StatelessWidget {
  const card({
    super.key,
    required this.name,
    required this.subtitle,
    this.tailing,
    this.leading,
    this.onTap,
    this.centered = false,
  });

  final  dynamic name;
  final String subtitle;
  final dynamic tailing;
  final Widget? leading;
  final VoidCallback? onTap;
  final bool centered;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final extraColors = theme.extension<AppExtraColors>();

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: leading == null
            ? null
            : Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color:
                      extraColors?.overlay ??
                      theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: IconTheme(
                    data: IconThemeData(
                      size: 20,
                      color: theme.colorScheme.onSurface,
                    ),
                    child: DefaultTextStyle(
                      style: theme.textTheme.bodyLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                      child: leading!,
                    ),
                  ),
                ),
              ),
        title:  IconTheme(
                data: IconThemeData(
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
           child: DefaultTextStyle(
                    style: theme.textTheme.titleLarge!,
          textAlign: centered == true ? TextAlign.center : TextAlign.start,
        child: name is Widget ? name as Widget : Text(name.toString()),
        ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodyMedium,
          textAlign: centered == true ? TextAlign.center : TextAlign.start,
        ),
        trailing: tailing == null
            ? null
            : IconTheme(
                data: IconThemeData(
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                child: DefaultTextStyle(
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  child: tailing!,
                ),
              ),
        onTap: onTap,
      ),
    );
  }
}

class settingcard extends StatelessWidget {
  const settingcard({
    super.key,
    required this.title,
    this.interactive = true,
    required this.tailing,

    this.onTap,
    this.centered = false,
  });

  final String title;

  final Widget? tailing;
  final bool interactive;
  final VoidCallback? onTap;
  final bool centered;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
       surfaceTintColor: Colors.transparent,
        color: theme.colorScheme.surfaceContainer,
       
       clipBehavior: Clip.antiAlias,
       
      child: ListTile(
       contentPadding: const EdgeInsets.all(16),
        title: Text(
          title,
          style: theme.textTheme. bodyMedium,
          textAlign: centered == true ? TextAlign.center : TextAlign.start,
        ),

        trailing: tailing == null
            ? null
            : IconTheme(
                data: IconThemeData(
                  size: 20,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                child: DefaultTextStyle(
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  child: tailing!,
                ),
              ),
        onTap: interactive ? onTap : null,
        enableFeedback: interactive,
      ),
    );
  }
}


class togglecard extends StatelessWidget {
  const togglecard({
    super.key,
    required this.title,
   required this.value,
required this.onChanged,

  
  });


  final String title;
  final bool value;
 final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
       surfaceTintColor: Colors.transparent,
        color: theme.colorScheme.surfaceContainer,
        clipBehavior: Clip.antiAlias,
      child: SwitchListTile(
       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
       value: value,
       onChanged:onChanged,
        title: Text(
          title,
          style: theme.textTheme. bodyMedium,
       
        ),

        
      ),
    );
  }
}

class IconBox extends StatelessWidget {
  const IconBox(this.icon, {super.key, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Center(
    child: Material(
      color: context.extra.surfaceAlt,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        child: SizedBox(width: 40, height: 40, child: Icon(icon, size: 20)),
      ),
    ),
  );
}