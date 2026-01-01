import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ModuleCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;

  const ModuleCard({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Material(
      color: colors.surface,
      child: InkWell(
        onTap: onTap,

        highlightColor: colors.primary,
        splashColor: colors.primary,

        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),

            border: Border.all(color: colors.outline, width: 0.8),
          ),
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: [
              SvgPicture.asset(
                iconPath,
                height: 40,

                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),

              const SizedBox(width: 16),

              Text(title, style: theme.textTheme.titleSmall),
            ],
          ),
        ),
      ),
    );
  }
}
