import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  final bool complete;
  final String title;
  final String rank;

  const QuestWidget({
    super.key,
    required this.complete,
    required this.rank,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colorSheme.secondaryContainer.withAlpha(25),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colorSheme.outline.withAlpha(20)),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colorSheme.primary.withAlpha(45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                complete ? Icons.task_alt : Icons.circle_outlined,
                color: colorSheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(
                    "Rank: $rank+",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: colorSheme.primary),
          ],
        ),
      ),
    );
  }
}
