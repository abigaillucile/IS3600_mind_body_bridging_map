import 'package:flutter/material.dart';
import 'package:attempt1/services/progress_service.dart';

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
              subtitle: Text(unlocked
                  ? (completed ? 'Completed' : 'Unlocked')
                  : 'Locked'),
              trailing: completed
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : unlocked
                      ? const Icon(Icons.chevron_right)
                      : const Icon(Icons.lock),
              onTap: unlocked
                  ? () async {
                      // Example action: mark complete for demo
                      await ProgressService.instance.complete(day, mapping);
                      // ignore: use_build_context_synchronously
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Marked Day $day • Map $mapping complete')),
                      );
                    }
                  : null,
            ),
          );
        },
      ),
    );
  }
}
