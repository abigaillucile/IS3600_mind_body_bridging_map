import 'package:flutter/material.dart';
import 'package:attempt1/services/progress_service.dart';
// Point this import to the actual file that defines the class you push.
// If your class is in decision_map1_bare.dart and named `DecisionMap1`, import that:
import 'package:attempt1/decision_map_1/decision_map1.dart'; // ← adjust if needed

class DayDetailPage extends StatelessWidget {
  final int day;

  const DayDetailPage({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Day $day'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 3, // three mappings per day
        itemBuilder: (context, index) {
          final mapping = index + 1;
          final unlocked = ProgressService.instance.isUnlocked(day, mapping);
          final completed = ProgressService.instance.isCompleted(day, mapping);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              title: Text('Mapping $mapping'),
              subtitle: Text(
                unlocked ? (completed ? 'Completed' : 'Unlocked') : 'Locked',
              ),
              trailing: completed
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : unlocked
                      ? const Icon(Icons.chevron_right)
                      : const Icon(Icons.lock),
              onTap: unlocked
                  ? () async {
                      await ProgressService.instance.beginMapping(day, mapping);
                      if (context.mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            // If your intro class is `DecisionMap1` in decision_map1_bare.dart:
                            builder: (_) => DecisionMap1(
                              day: day,
                              mapping: mapping,
                            ),
                          ),
                        );
                      }
                    }
                  : null,
            ),
          );
        },
      ),
    );
  }
}
