// lib/steps/step2/step2_overview_page.dart
import 'package:flutter/material.dart';
import 'package:attempt1/services/progress_service.dart';
import 'package:attempt1/steps/steps_overview_page.dart';
import 'package:attempt1/steps/step2/troubling_situation/troubling_situation_map1.dart';
import 'package:attempt1/steps/step2/troubling_situation_discussion/discussion_instruction_page.dart';
import 'package:attempt1/steps/step2/daily_thinking_modes/daily_thinking_map1.dart';
import 'package:attempt1/steps/step2/decision_mapping_discussion/discussion_instruction_page.dart';

/// Step 2 Overview page - shows all Step 2 sub-sections.
/// Similar UI to DayOverviewPage but for Step 2 sub-items.
class Step2OverviewPage extends StatelessWidget {
  const Step2OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Step 2: Experiencing Your Thinking Modes'),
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
                    'Choose your section. You can only proceed in order.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Troubling Situation Map Flow
                  _Step2Tile(
                    title: 'Troubling Situation Map Flow',
                    unlocked: ProgressService.instance.isStepUnlocked('step2_troubling_situation_map'),
                    complete: ProgressService.instance.isStepCompleted('step2_troubling_situation_map'),
                    onTap: ProgressService.instance.isStepUnlocked('step2_troubling_situation_map')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TroublingSituationMap1(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Troubling Situation Discussion
                  _Step2Tile(
                    title: 'Troubling Situation Discussion',
                    unlocked: ProgressService.instance.isStepUnlocked('step2_troubling_situation_discussion'),
                    complete: ProgressService.instance.isStepCompleted('step2_troubling_situation_discussion'),
                    onTap: ProgressService.instance.isStepUnlocked('step2_troubling_situation_discussion')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TroublingSituationDiscussionInstructionPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Daily Thinking Modes and Activities Instruction
                  _Step2Tile(
                    title: 'Daily Thinking Modes and Activities Instruction',
                    unlocked: ProgressService.instance.isStepUnlocked('step2_daily_thinking_modes'),
                    complete: ProgressService.instance.isStepCompleted('step2_daily_thinking_modes'),
                    onTap: ProgressService.instance.isStepUnlocked('step2_daily_thinking_modes')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DailyThinkingModesMap1(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Decision Mapping Discussion
                  _Step2Tile(
                    title: 'Decision Mapping Discussion',
                    unlocked: ProgressService.instance.isStepUnlocked('step2_decision_mapping_discussion'),
                    complete: ProgressService.instance.isStepCompleted('step2_decision_mapping_discussion'),
                    onTap: ProgressService.instance.isStepUnlocked('step2_decision_mapping_discussion')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DecisionMappingDiscussionInstructionPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Conclusion Text
                  _Step2Tile(
                    title: 'Conclusion Text',
                    unlocked: ProgressService.instance.isStepUnlocked('step2_conclusion'),
                    complete: ProgressService.instance.isStepCompleted('step2_conclusion'),
                    onTap: ProgressService.instance.isStepUnlocked('step2_conclusion')
                        ? () {
                            // TODO: Navigate to Step 2 Conclusion when implemented
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Step 2 Conclusion coming soon'),
                              ),
                            );
                          }
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Step2Tile extends StatelessWidget {
  final String title;
  final bool unlocked;
  final bool complete;
  final VoidCallback? onTap;

  const _Step2Tile({
    required this.title,
    required this.unlocked,
    required this.complete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = unlocked ? const Color(0xFFDDDDDD) : const Color(0xFFEAEAEA);
    final borderRadius = BorderRadius.circular(10);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14.0),
      child: InkWell(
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
                  title,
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
      ),
    );
  }
}
