// lib/steps/steps_overview_page.dart
import 'package:flutter/material.dart';
import 'package:attempt1/services/progress_service.dart';
import 'package:attempt1/steps/introduction_page.dart';
import 'package:attempt1/steps/step1/step1_instruction_page.dart';
import 'package:attempt1/steps/step2/step2_overview_page.dart';
import 'package:attempt1/days/day_overview_page.dart';

/// Main entry point showing all steps in the Active Decision-Making Workbook.
/// Displays progress with checkmarks for completed steps and locks for incomplete ones.
class StepsOverviewPage extends StatelessWidget {
  const StepsOverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workbook Mainscreen'),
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
                    'Choose your step. You can only proceed in order.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontFamily: 'Karla',
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Introduction
                  _StepTile(
                    title: 'Introduction',
                    unlocked: ProgressService.instance.isStepUnlocked('introduction'),
                    complete: ProgressService.instance.isStepCompleted('introduction'),
                    onTap: ProgressService.instance.isStepUnlocked('introduction')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const IntroductionPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Step 1: Recognizing Your Thinking Modes
                  _StepTile(
                    title: 'Step 1: Recognizing Your Thinking Modes',
                    unlocked: ProgressService.instance.isStepUnlocked('step1'),
                    complete: ProgressService.instance.isStepCompleted('step1'),
                    onTap: ProgressService.instance.isStepUnlocked('step1')
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const Step1InstructionPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Step 2: Experiencing Your Thinking Modes
                  _StepTile(
                    title: 'Step 2: Experiencing Your Thinking Modes',
                    unlocked: ProgressService.instance.isStep2Unlocked(),
                    complete: ProgressService.instance.isStep2Completed(),
                    onTap: ProgressService.instance.isStep2Unlocked()
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const Step2OverviewPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Step 3: Rewiring Your Brain (5-day training)
                  _StepTile(
                    title: 'Step 3: Rewiring Your Brain',
                    unlocked: ProgressService.instance.isStep3Unlocked(),
                    complete: ProgressService.instance.isStepCompleted('step3'),
                    onTap: ProgressService.instance.isStep3Unlocked()
                        ? () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DayOverviewPage(),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Reflection on the Training
                  _StepTile(
                    title: 'Reflection on the Training',
                    unlocked: ProgressService.instance.isStepUnlocked('reflection_on_training'),
                    complete: ProgressService.instance.isStepCompleted('reflection_on_training'),
                    onTap: ProgressService.instance.isStepUnlocked('reflection_on_training')
                        ? () {
                            // TODO: Navigate to Reflection on Training page when implemented
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Reflection on the Training coming soon'),
                              ),
                            );
                          }
                        : null,
                  ),
                  
                  // Done!
                  _StepTile(
                    title: 'Done!',
                    unlocked: ProgressService.instance.isStepUnlocked('done'),
                    complete: ProgressService.instance.isStepCompleted('done'),
                    onTap: ProgressService.instance.isStepUnlocked('done')
                        ? () {
                            // TODO: Navigate to Done page when implemented
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Done page coming soon'),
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

class _StepTile extends StatelessWidget {
  final String title;
  final bool unlocked;
  final bool complete;
  final VoidCallback? onTap;

  const _StepTile({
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
