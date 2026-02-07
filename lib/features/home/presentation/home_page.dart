import 'package:fitness_app/app/design/design_tokens.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _selected = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DT.bg,
      appBar: AppBar(
        backgroundColor: DT.bg,
        elevation: 0,
        toolbarHeight: 100,
        title: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: DT.bgWhite, width: 2.0),
                boxShadow: [
                  BoxShadow(
                    color: DT.shadowMedium,
                    blurRadius: 10,
                    offset: const Offset(0, 2.0),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  "https://cdn.pixabay.com/photo/2026/02/01/23/19/foxes-10100209_960_720.jpg",
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: DT.iconLightGrey.withValues(alpha: 0.3),
                    child: const Icon(Icons.person, color: DT.iconGrey),
                  ),
                ),
              ),
            ),
            const SizedBox(width: DT.s4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Hello Jane',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: DT.textPrimary,
                    ),
                  ),
                  const SizedBox(height: DT.s1),
                  Text(
                    'Today ${DateFormat('d MMM,').format(DateTime.now())}',
                    style: TextStyle(fontSize: 14, color: DT.textSecondary),
                  ),
                ],
              ),
            ),

            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DT.bgWhite,
                borderRadius: BorderRadius.circular(DT.rCardSmall),
                boxShadow: [
                  BoxShadow(
                    color: DT.shadowLight,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(Icons.search, color: DT.iconGrey, size: 20),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(DT.s5),
        child: Column(
          children: [
            // daily challenge card
            _DailyChallengeCard(),
            const SizedBox(height: DT.s6),

            // Weekly list Component
            _WeeklyListComponent(
              selectedDate: _selected,
              onDateSelected: (date) => setState(() {
                _selected = date;
              }),
            ),
            const SizedBox(height: DT.s6),

            //Your plan section
            SizedBox(
              height: 200,
              child: Row(
                children: [
                  Expanded(
                    child: _PlanCard(
                      color: DT.cardYellow,
                      difficulty: 'Medium',
                      time: '14:00-15:00',
                      title: 'Yoga Group',
                      date: '25 Nov',
                      room: 'A5 room',
                      trainer: 'Tiffany jones',
                      trainerImage:
                          'https://cdn.pixabay.com/photo/2020/03/31/19/20/dog-4988985_1280.jpg',
                      isLeft: true,
                      onTap: () => context.go('/session-detail'),
                    ),
                  ),
                  const SizedBox(width: DT.s4),
                  Expanded(
                    child: _PlanCard(
                      color: DT.cardBlue,
                      difficulty: 'Light',
                      time: '14:00-15:00',
                      title: 'Balance',
                      date: '28 Nov',
                      room: 'A2 room',
                      trainer: 'Tiffany jones',
                      trainerImage:
                          'https://cdn.pixabay.com/photo/2020/03/31/19/20/dog-4988985_1280.jpg',
                      isLeft: false,
                      onTap: () => context.go('/session-detail'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DT.s4),

            //social media card
            _SocialMediaCard(),
          ],
        ),
      ),
    );
  }
}

class _DailyChallengeCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DT.s5),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [DT.challengeGradientStart, DT.challengeGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(DT.rCard),
        boxShadow: [
          BoxShadow(
            color: DT.shadowDark,
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daily challenge',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: DT.textPrimary,
                  ),
                ),
                const SizedBox(height: DT.s2),
                const Text(
                  'Do your plan before 09:00 AM',
                  style: TextStyle(fontSize: 14, color: DT.textSecondary),
                ),
                const SizedBox(height: DT.s4),
                Row(
                  children: [
                    _UserChip(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2026/02/01/23/19/foxes-10100209_960_720.jpg',
                    ),
                    Transform.translate(
                      offset: const Offset(-8.0, 0),
                      child: _UserChip(
                        imageUrl:
                            'https://cdn.pixabay.com/photo/2026/02/01/23/19/foxes-10100209_960_720.jpg',
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(-16.0, 0),
                      child: _UserChip(
                        imageUrl:
                            'https://cdn.pixabay.com/photo/2026/02/01/23/19/foxes-10100209_960_720.jpg',
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(-24, 0),
                      child: _UserChip(
                        imageUrl:
                            'https://cdn.pixabay.com/photo/2026/02/01/23/19/foxes-10100209_960_720.jpg',
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(-32.0, 0),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: DT.bgWhite,
                          shape: BoxShape.circle,
                          border: Border.all(color: DT.bgWhite, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            '+4',
                            style: TextStyle(
                              fontSize: 12.0,
                              fontWeight: FontWeight.w600,
                              color: DT.textGrey,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UserChip extends StatelessWidget {
  final String imageUrl;

  const _UserChip({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: DT.bgWhite, width: 2.0),
      ),
      child: ClipOval(
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: DT.iconLightGrey.withValues(alpha: 0.3),
            child: const Icon(Icons.person, color: DT.iconGrey),
          ),
        ),
      ),
    );
  }
}

class _WeeklyListComponent extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateSelected;

  const _WeeklyListComponent({
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 7,
        itemBuilder: (context, index) {
          final date = startOfWeek.add(Duration(days: index));
          final isSelected =
              date.day == selectedDate.day &&
              date.month == selectedDate.month &&
              date.year == selectedDate.year;

          return GestureDetector(
            onTap: () => onDateSelected(date),
            child: Container(
              width: 50,
              margin: const EdgeInsets.only(right: DT.s3),
              decoration: BoxDecoration(
                color: isSelected ? DT.bgBlack : DT.bgWhite,
                borderRadius: BorderRadius.circular(DT.rCardSmall),
                boxShadow: [
                  BoxShadow(
                    color: DT.shadowMedium,
                    blurRadius: 10,
                    offset: const Offset(0, 2.0),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date),
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected ? DT.textWhite : DT.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    DateFormat('d').format(date),
                    style: TextStyle(
                      fontSize: 16,
                      color: isSelected ? DT.textWhite : DT.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final Color color;
  final String difficulty;
  final String date;
  final String title;
  final String time;
  final String room;
  final String trainer;
  final String trainerImage;
  final bool isLeft;
  final VoidCallback onTap;

  const _PlanCard({
    required this.color,
    required this.difficulty,
    required this.date,
    required this.time,
    required this.room,
    required this.title,
    required this.trainer,
    required this.trainerImage,
    required this.isLeft,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(DT.s4),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(DT.rChip),
          boxShadow: [
            BoxShadow(
              color: DT.shadowMedium,
              blurRadius: 10,
              offset: const Offset(0, 2.0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: DT.s2,
                vertical: DT.s1,
              ),
              decoration: BoxDecoration(
                color: DT.bgWhite.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(DT.s2),
              ),
              child: Text(
                difficulty,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: DT.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: DT.s3),
            Text(date, style: TextStyle(fontSize: 12, color: DT.textSecondary)),
            Text(time, style: TextStyle(fontSize: 12, color: DT.textSecondary)),
            Text(room, style: TextStyle(fontSize: 12, color: DT.textSecondary)),
            const Spacer(),
            Row(
              children: [
                if (isLeft) ...[
                  CircleAvatar(
                    radius: 12.0,
                    backgroundImage: NetworkImage(trainerImage),
                  ),
                  const SizedBox(width: DT.s2),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Trainer',
                        style: TextStyle(
                          fontSize: 10.0,
                          color: DT.textSecondary,
                        ),
                      ),
                      Text(
                        trainer,
                        style: TextStyle(
                          fontSize: 12.0,
                          color: DT.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  const Spacer(),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: DT.iconLightGrey.withValues(alpha: 0.3),
                    ),
                    child: const Icon(
                      Icons.extension,
                      color: DT.iconGrey,
                      size: 20.0,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialMediaCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _SocialIcon(icon: Icons.camera_alt, color: DT.socialPink),
          _SocialIcon(icon: Icons.play_circle_outline, color: DT.socialRed),
          _SocialIcon(icon: Icons.chat_bubble_outline, color: DT.socialBlue),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _SocialIcon({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: DT.bgWhite,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: DT.shadowMedium,
            blurRadius: 10,
            offset: const Offset(0, 2.0),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 20.0),
    );
  }
}
