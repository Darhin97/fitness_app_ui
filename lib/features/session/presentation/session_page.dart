import 'package:fitness_app/app/design/design_tokens.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SessionPage extends StatelessWidget {
  const SessionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: DT.bg,
        elevation: 0,
        title: const Text(
          'Sessions',
          style: TextStyle(
            color: DT.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DT.s5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Availbale Sessions',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: DT.textPrimary,
              ),
            ),
            const SizedBox(height: DT.s2),

            const Text(
              'Choose your workout session',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: DT.textPrimary,
              ),
            ),
            const SizedBox(height: DT.s6),

            _SessionCard(
              title: "Yoga Group",
              trainer: 'Tiffany jones',
              duration: '45 min',
              difficulty: 'Medium',
              calories: '115 kcal',
              description:
                  'Gentle vinvasa flow to improve flexibility and balance.',
              color: DT.cardYellow,
              onTap: () => context.go('/session-detail'),
            ),
            const SizedBox(height: DT.s4),
            _SessionCard(
              title: "Balance",
              trainer: 'Tiffany jones',
              duration: '45 min',
              difficulty: 'Medium',
              calories: '115 kcal',
              description:
                  'Gentle vinvasa flow to improve flexibility and balance.',
              color: DT.cardRed,
              onTap: () => context.go('/session-detail'),
            ),
            const SizedBox(height: DT.s4),
            _SessionCard(
              title: "Thai Chi",
              trainer: 'Tiffany jones',
              duration: '45 min',
              difficulty: 'Hard',
              calories: '115 kcal',
              description:
                  'Gentle vinvasa flow to improve flexibility and balance.',
              color: DT.cardBlue,
              onTap: () => context.go('/session-detail'),
            ),
            const SizedBox(height: DT.s4),
            _SessionCard(
              title: "Samba Dance",
              trainer: 'Tiffany jones',
              duration: '45 min',
              difficulty: 'Light',
              calories: '115 kcal',
              description:
                  'Gentle vinvasa flow to improve flexibility and balance.',
              color: DT.cardOrange,
              onTap: () => context.go('/session-detail'),
            ),
            const SizedBox(height: DT.s4),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String title;
  final String trainer;
  final String duration;
  final String difficulty;
  final String calories;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _SessionCard({
    required this.title,
    required this.trainer,
    required this.duration,
    required this.difficulty,
    required this.calories,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(DT.s5),
        decoration: BoxDecoration(
          color: DT.bgWhite,

          borderRadius: BorderRadius.circular(DT.s5),
          border: Border.all(color: DT.bgWhite, width: 2.0),
        ),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 80,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: DT.s4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w600,
                          color: DT.textPrimary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: DT.s2,
                          vertical: DT.s1,
                        ),
                        decoration: BoxDecoration(
                          color: _getDifficultyColor(
                            difficulty,
                          ).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(DT.s2),
                        ),
                        child: Text(
                          difficulty,
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.w500,
                            color: _getDifficultyColor(difficulty),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: DT.s2),

                  Text(
                    "Trainer: $trainer",
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: DT.textSecondary,
                    ),
                  ),

                  const SizedBox(height: DT.s2),

                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: DT.textSecondary,
                      height: 1.4,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: DT.s2),

                  Row(
                    children: [
                      _InfoChip(icon: Icons.access_time, text: duration),
                      const SizedBox(height: DT.s3),
                      _InfoChip(
                        icon: Icons.local_fire_department,
                        text: calories,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: DT.s4),

            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(DT.rChip),
              ),
              child: Icon(Icons.arrow_forward_ios, color: color, size: 16.0),
            ),
          ],
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty.toLowerCase()) {
      case 'light':
        return DT.difficultyLight;

      case 'medium':
        return DT.difficultyMediun;

      case 'hard':
        return DT.difficultyHard;

      default:
        return DT.iconGrey;
    }
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16.0, color: DT.iconGrey),
        const SizedBox(width: DT.s1),
        Text(
          text,
          style: const TextStyle(
            fontSize: 12.0,
            color: DT.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
