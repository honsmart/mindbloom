import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/workout_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  String? _selectedWorkout;
  int _duration = 30;
  bool _saving = false;

  static const _workouts = [
    _WorkoutType('Morning Yoga', Icons.self_improvement, Color(0xFF8E44AD), 150),
    _WorkoutType('Cardio Run', Icons.directions_run, Color(0xFFE74C3C), 400),
    _WorkoutType('HIIT', Icons.fitness_center, Color(0xFFE67E22), 350),
    _WorkoutType('Strength', Icons.sports_martial_arts, Color(0xFF2980B9), 300),
    _WorkoutType('Cycling', Icons.pedal_bike, Color(0xFF27AE60), 280),
    _WorkoutType('Stretching', Icons.accessibility_new, Color(0xFFE91E8C), 100),
  ];

  Future<void> _log() async {
    if (_selectedWorkout == null) return;
    setState(() => _saving = true);

    final workout = _workouts.firstWhere((w) => w.name == _selectedWorkout);
    final calories = (workout.caloriesPerHour * _duration / 60).round();

    await context.read<WorkoutProvider>().logWorkout(
      name: workout.name,
      durationMinutes: _duration,
      caloriesBurned: calories,
    );

    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$_selectedWorkout logged! $calories kcal burned'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
      setState(() => _selectedWorkout = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Workout', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats bar
            Consumer<WorkoutProvider>(
              builder: (_, w, __) => Row(
                children: [
                  _StatPill(
                    label: 'Sessions',
                    value: w.sessions.length.toString(),
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  _StatPill(
                    label: 'Minutes',
                    value: w.totalMinutes.toString(),
                    color: AppColors.navy,
                  ),
                  const SizedBox(width: 12),
                  _StatPill(
                    label: 'Calories',
                    value: w.totalCalories.toString(),
                    color: const Color(0xFFE74C3C),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text('Select workout', style: AppTextStyles.h3),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
              children: _workouts.map((w) {
                final isSelected = _selectedWorkout == w.name;
                return GestureDetector(
                  onTap: () => setState(() => _selectedWorkout = w.name),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSelected ? w.color : AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSelected ? w.color : AppColors.inputBorder,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(w.icon,
                            color:
                                isSelected ? Colors.white : w.color,
                            size: 32),
                        const SizedBox(height: 6),
                        Text(
                          w.name,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption.copyWith(
                            color: isSelected ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            Text('Duration: ${_duration}min', style: AppTextStyles.h3),
            Slider(
              value: _duration.toDouble(),
              min: 10,
              max: 120,
              divisions: 22,
              label: '${_duration}min',
              onChanged: (v) => setState(() => _duration = v.round()),
              activeColor: AppColors.primary,
            ),
            const SizedBox(height: 24),

            MindbloomButton(
              label: 'Log Workout',
              isLoading: _saving,
              onPressed: _selectedWorkout != null ? _log : null,
            ),
            const SizedBox(height: 32),

            Text('Recent Sessions', style: AppTextStyles.h3),
            const SizedBox(height: 12),
            Consumer<WorkoutProvider>(
              builder: (_, w, __) {
                if (w.sessions.isEmpty) {
                  return Center(
                    child: Text('No sessions yet',
                        style: AppTextStyles.body2
                            .copyWith(color: AppColors.textGrey)),
                  );
                }
                return Column(
                  children: w.sessions.take(5).map((s) {
                    final workout = _workouts.firstWhere(
                      (w) => w.name == s.name,
                      orElse: () => _workouts.first,
                    );
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: workout.color.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(workout.icon, color: workout.color, size: 22),
                      ),
                      title: Text(s.name, style: AppTextStyles.body1),
                      subtitle: Text('${s.durationMinutes} min',
                          style: AppTextStyles.caption),
                      trailing: Text('${s.caloriesBurned} kcal',
                          style: AppTextStyles.body2
                              .copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutType {
  final String name;
  final IconData icon;
  final Color color;
  final int caloriesPerHour;
  const _WorkoutType(this.name, this.icon, this.color, this.caloriesPerHour);
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatPill({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(value,
                style: AppTextStyles.h3
                    .copyWith(color: Colors.white, fontSize: 22)),
            Text(label,
                style: AppTextStyles.caption.copyWith(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
