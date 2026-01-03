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
    final radius = BorderRadius.circular(12);

    return Material(
      elevation: 1,
      color: colors.surface,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,

        highlightColor: colors.primary,
        splashColor: colors.primary,
        borderRadius: radius,

        child: Container(
          decoration: BoxDecoration(
            borderRadius: radius,

            border: Border.all(color: colors.outline, width: 0.8),
          ),
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: [
              SvgPicture.asset(
                iconPath,
                height: 50,

                colorFilter: ColorFilter.mode(
                  colors.secondary,
                  BlendMode.srcIn,
                ),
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
