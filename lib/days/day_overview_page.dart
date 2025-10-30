import 'package:flutter/material.dart';
import 'package:attempt1/services/progress_service.dart';
import 'package:attempt1/days/day_detail_page.dart';

class DayOverviewPage extends StatelessWidget {
  const DayOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Training — Days 1–5'),
        backgroundColor: const Color(0xFF4682B4),
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        child: Column(children: const [DrawerHeader(child: Text('Menu'))]),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 12),
                  const Text(
                    'Choose your day. You can only proceed in order.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ...List.generate(5, (i) {
                    final day = i + 1;
                    // Day unlocked if Mapping 1 is unlocked
                    final unlocked = ProgressService.instance.isUnlocked(day, 1);
                    // Day complete if Mapping 3 is completed
                    final complete = ProgressService.instance.isCompleted(day, 3);

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14.0),
                      child: _DayTile(
                        day: day,
                        unlocked: unlocked,
                        complete: complete,
                        onTap: unlocked
                            ? () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => DayDetailPage(day: day),
                                  ),
                                );
                              }
                            : null,
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DayTile extends StatelessWidget {
  final int day;
  final bool unlocked;
  final bool complete;
  final VoidCallback? onTap;

  const _DayTile({
    required this.day,
    required this.unlocked,
    required this.complete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = unlocked ? const Color(0xFFDDDDDD) : const Color(0xFFEAEAEA);
    final borderRadius = BorderRadius.circular(10);

    return InkWell(
      onTap: onTap,
      borderRadius: borderRadius,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: borderRadius,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Day $day',
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Karla',
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (complete)
              const Icon(Icons.check_circle, color: Colors.green, size: 24)
            else if (!unlocked)
              const Icon(Icons.lock, color: Colors.black54, size: 22)
            else
              const Icon(Icons.chevron_right, color: Colors.black54, size: 24),
          ],
        ),
      ),
    );
  }
}
