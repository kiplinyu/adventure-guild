import 'package:adventurer_guild/widgets/chip_widget.dart';
import 'package:adventurer_guild/widgets/header_widget.dart';
import 'package:adventurer_guild/widgets/quest_widget.dart';
import 'package:flutter/material.dart';

const dataQuest = {
  '1': {'complete': true, 'rank': "D", 'title': "Hunt 10 Wolf"},
  '2': {'complete': false, 'rank': "S", 'title': "Defeat Fire Dragon"},
  '3': {'complete': false, 'rank': "C", 'title': "Hunt 3 Black Bear"},
  '4': {'complete': true, 'rank': "F", 'title': "Gather 12 Herb"},
  '5': {'complete': true, 'rank': "F", 'title': "Deliver Secret Message"},
  '6': {'complete': false, 'rank': "B", 'title': "Defend Village from Bandit"},
  '7': {'complete': false, 'rank': "B", 'title': "Kill 30 Goblins"},
  '8': {'complete': true, 'rank': "F", 'title': "Find Lost Cat"},
  '9': {'complete': false, 'rank': "SS", 'title': "Defeat Ancient Dragon"},
  '10': {'complete': false, 'rank': "SSS", 'title': "Recruit Frieren to Party"},
};

class QuestPage extends StatelessWidget {
  final String name;
  final int level;
  final String role;
  final String rank;

  const QuestPage({
    super.key,
    required this.name,
    required this.level,
    required this.rank,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Container(
          padding: EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(color: colorSheme.surface),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              HeaderWidget(name: name, level: level, role: role, rank: rank),
              SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChipWidget(
                    color: Colors.red,
                    icon: Icons.favorite,
                    label: "HP: ",
                    value: 65,
                  ),
                  ChipWidget(
                    color: Colors.blue,
                    icon: Icons.shield,
                    label: "Shield: ",
                    value: 100,
                  ),
                  ChipWidget(
                    color: Colors.orange,
                    icon: Icons.water_drop,
                    label: "Damage: ",
                    value: 180,
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                "Today's Quest",
                style: TextStyle(fontSize: 16, fontWeight: .bold),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 12,
                children: [
                  for (var quests in dataQuest.values)
                    QuestWidget(
                      complete: quests['complete'] as bool,
                      rank: quests['rank'] as String,
                      title: quests['title'] as String,
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
